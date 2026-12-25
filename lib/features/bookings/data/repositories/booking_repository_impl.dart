import 'dart:convert';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/constants/app_constants.dart';
import 'package:travluv/core/errors/app_failure.dart';
import 'package:travluv/core/network/api_client.dart';
import 'package:travluv/core/network/api_endpoints.dart';
import 'package:travluv/core/network/api_response.dart';
import 'package:travluv/core/storage/app_database.dart';
import 'package:travluv/features/bookings/data/models/booking_dtos.dart';
import 'package:travluv/features/bookings/domain/entities/booking.dart';
import 'package:travluv/features/bookings/domain/repositories/booking_repository.dart';

part 'booking_repository_impl.g.dart';

class BookingRepositoryImpl implements BookingRepository {
  const BookingRepositoryImpl(this._api, this._database);

  final ApiClient _api;
  final AppDatabase _database;

  @override
  Future<Quote> quote(BookingDraft draft) async {
    final dto = await _api.send(
      'POST',
      ApiEndpoints.quotes,
      QuoteDto.fromJson,
      body: _body(draft),
    );
    return dto.toEntity();
  }

  @override
  Future<Booking> create(
    BookingDraft draft, {
    required String quoteId,
    required String idempotencyKey,
  }) async {
    final dto = await _api.send(
      'POST',
      ApiEndpoints.bookings,
      BookingDto.fromJson,
      body: {..._body(draft), 'quote_id': quoteId},
      idempotencyKey: idempotencyKey,
    );
    return dto.toEntity();
  }

  @override
  Future<Paged<Booking>> list(BookingScope scope, {String? cursor}) async {
    final cacheKey = 'bookings.${scope.name}';
    try {
      final page = await _api.getPage(
        ApiEndpoints.bookings,
        BookingDto.fromJson,
        query: {
          'scope': scope.name,
          'cursor': cursor,
          'limit': AppConstants.pageSize,
        },
      );
      if (cursor == null) {
        await _database.saveResponse(
          cacheKey,
          jsonEncode([for (final item in page.items) item.toJson()]),
        );
      }
      return page.map((item) => item.toEntity());
    } on AppFailure catch (error) {
      final isConnectionProblem =
          error is OfflineFailure || error is TimeoutFailure;
      if (cursor != null || !isConnectionProblem) rethrow;
      final cached = await _database.readResponse(cacheKey);
      if (cached == null) rethrow;
      return Paged(
        items: [
          for (final item in jsonDecode(cached) as List)
            BookingDto.fromJson(item as Json).toEntity(),
        ],
      );
    }
  }

  @override
  Future<Booking> byId(String id) async {
    final dto = await _api.getObject(
      ApiEndpoints.booking(id),
      BookingDto.fromJson,
    );
    return dto.toEntity();
  }

  Json _body(BookingDraft draft) => {
    ...draft.toQuery(),
    'guests': draft.guests,
    'rooms': draft.rooms,
  };
}

@Riverpod(keepAlive: true)
BookingRepository bookingRepository(Ref ref) => BookingRepositoryImpl(
  ref.watch(apiClientProvider),
  ref.watch(appDatabaseProvider),
);
