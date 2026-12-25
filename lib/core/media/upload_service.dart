import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:path/path.dart' as p;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/errors/failure_mapper.dart';
import 'package:travluv/core/media/media_rules.dart';
import 'package:travluv/core/network/api_client.dart';
import 'package:travluv/core/network/api_endpoints.dart';
import 'package:travluv/core/network/dio_client.dart';
import 'package:travluv/core/utils/enum_codec.dart';

part 'upload_service.freezed.dart';
part 'upload_service.g.dart';

enum UploadPurpose { avatar, propertyPhoto, propertyVideo, hostDocument }

/// Upload authorization issued by the backend.
///
/// With [fields] it is an S3 POST policy sent as multipart; without, it is a
/// pre-signed PUT. Supporting both leaves that choice to the backend.
@freezed
abstract class UploadTicket with _$UploadTicket {
  const factory UploadTicket({
    required String uploadId,
    required String url,
    @Default(<String, String>{}) Map<String, String> headers,
    Map<String, String>? fields,
  }) = _UploadTicket;

  factory UploadTicket.fromJson(Map<String, dynamic> json) =>
      _$UploadTicketFromJson(json);
}

class UploadService {
  const UploadService(this._api, this._storage);

  final ApiClient _api;
  final Dio _storage;

  /// Uploads [file] and returns the id to attach to a resource.
  ///
  /// The file goes straight to S3 as a stream, so a large video is neither
  /// proxied through the API nor held in memory.
  Future<String> upload(
    File file, {
    required MediaKind kind,
    required UploadPurpose purpose,
    void Function(double progress)? onProgress,
    CancelToken? cancelToken,
  }) async {
    try {
      final length = await file.length();
      final header = await file
          .openRead(0, 64)
          .expand((bytes) => bytes)
          .toList();
      final mimeType = validateMedia(
        kind: kind,
        path: file.path,
        header: header,
        length: length,
      );
      final digest = await sha256.bind(file.openRead()).first;

      final ticket = await _api.send(
        'POST',
        ApiEndpoints.uploads,
        UploadTicket.fromJson,
        body: {
          'purpose': enumToApi(purpose),
          'content_type': mimeType,
          'content_length': length,
          'checksum_sha256': base64Encode(digest.bytes),
        },
        cancelToken: cancelToken,
      );

      void report(int sent, int total) {
        if (total > 0) onProgress?.call(sent / total);
      }

      final fields = ticket.fields;
      if (fields != null) {
        await _storage.post<void>(
          ticket.url,
          // S3 ignores every field that follows the file.
          data: FormData.fromMap({
            ...fields,
            'file': await MultipartFile.fromFile(
              file.path,
              filename: p.basename(file.path),
              contentType: DioMediaType.parse(mimeType),
            ),
          }),
          onSendProgress: report,
          cancelToken: cancelToken,
        );
      } else {
        await _storage.put<void>(
          ticket.url,
          data: file.openRead(),
          options: Options(
            headers: {
              Headers.contentLengthHeader: length,
              Headers.contentTypeHeader: mimeType,
              ...ticket.headers,
            },
          ),
          onSendProgress: report,
          cancelToken: cancelToken,
        );
      }
      return ticket.uploadId;
    } on Object catch (error, stackTrace) {
      Error.throwWithStackTrace(mapToFailure(error), stackTrace);
    }
  }
}

@Riverpod(keepAlive: true)
UploadService uploadService(Ref ref) =>
    UploadService(ref.watch(apiClientProvider), ref.watch(storageDioProvider));
