import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/constants/app_constants.dart';
import 'package:travluv/core/network/api_client.dart';
import 'package:travluv/core/network/api_endpoints.dart';
import 'package:travluv/core/network/api_response.dart';
import 'package:travluv/core/utils/date_codec.dart';
import 'package:travluv/core/utils/enum_codec.dart';
import 'package:travluv/features/bookings/data/models/booking_dtos.dart';
import 'package:travluv/features/bookings/domain/entities/booking.dart';
import 'package:travluv/features/host/data/models/host_dtos.dart';
import 'package:travluv/features/host/domain/entities/host_entities.dart';
import 'package:travluv/features/host/domain/repositories/host_repository.dart';
import 'package:travluv/shared/models/money.dart';

part 'host_repository_impl.g.dart';

class HostRepositoryImpl implements HostRepository {
  const HostRepositoryImpl(this._api);

  final ApiClient _api;

  @override
  Future<HostDashboard> dashboard() async => (await _api.getObject(
    ApiEndpoints.hostDashboard,
    HostDashboardDto.fromJson,
  )).toEntity();

  @override
  Future<HostEarnings> earnings() async => (await _api.getObject(
    ApiEndpoints.hostEarnings,
    HostEarningsDto.fromJson,
  )).toEntity();

  @override
  Future<List<HostProperty>> properties() async => [
    for (final item in await _api.getList(
      ApiEndpoints.hostProperties,
      HostPropertyDto.fromJson,
    ))
      item.toEntity(),
  ];

  @override
  Future<HostProperty> createProperty(
    PropertyInput input, {
    required String idempotencyKey,
  }) async => (await _api.send(
    'POST',
    ApiEndpoints.hostProperties,
    HostPropertyDto.fromJson,
    body: _input(input),
    idempotencyKey: idempotencyKey,
  )).toEntity();

  @override
  Future<HostProperty> updateProperty(String id, PropertyInput input) async =>
      (await _api.send(
        'PATCH',
        ApiEndpoints.hostProperty(id),
        HostPropertyDto.fromJson,
        body: _input(input),
      )).toEntity();

  @override
  Future<void> addPhotos(String propertyId, List<String> uploadIds) =>
      _api.command(
        'POST',
        ApiEndpoints.hostPropertyPhotos(propertyId),
        body: {'upload_ids': uploadIds},
      );

  @override
  Future<void> setVideo(
    String propertyId, {
    required String videoUploadId,
    String? posterUploadId,
  }) => _api.command(
    'PUT',
    ApiEndpoints.hostPropertyVideo(propertyId),
    body: {
      'video_upload_id': videoUploadId,
      'poster_upload_id': ?posterUploadId,
    },
  );

  @override
  Future<void> submitForReview(String propertyId, String documentUploadId) =>
      _api.command(
        'PATCH',
        ApiEndpoints.hostProperty(propertyId),
        body: {
          'document_upload_id': documentUploadId,
          'status': enumToApi(ListingStatus.inReview),
        },
      );

  @override
  Future<List<HostRoom>> rooms(String propertyId) async => [
    for (final item in await _api.getList(
      ApiEndpoints.hostRooms(propertyId),
      HostRoomDto.fromJson,
    ))
      item.toEntity(),
  ];

  @override
  Future<void> addRoom(
    String propertyId, {
    required String name,
    required int maxGuests,
    required int units,
    required Money pricePerNight,
    required String idempotencyKey,
  }) => _api.command(
    'POST',
    ApiEndpoints.hostRooms(propertyId),
    body: {
      'name': name,
      'max_guests': maxGuests,
      'units': units,
      'price_per_night': pricePerNight.toJson(),
    },
    idempotencyKey: idempotencyKey,
  );

  @override
  Future<List<CalendarDay>> calendar(
    String roomId, {
    required DateTime from,
    required DateTime to,
  }) async => [
    for (final item in await _api.getList(
      ApiEndpoints.hostCalendar(roomId),
      CalendarDayDto.fromJson,
      query: {'from': dateOnly(from), 'to': dateOnly(to)},
    ))
      item.toEntity(),
  ];

  @override
  Future<void> updateDay(
    String roomId,
    DateTime date, {
    required int available,
    required Money price,
    required bool closed,
  }) => _api.command(
    'PUT',
    ApiEndpoints.hostCalendar(roomId),
    body: {
      'date': dateOnly(date),
      'available': available,
      'price': price.toJson(),
      'closed': closed,
    },
  );

  @override
  Future<List<HostSlot>> slots(String roomId) async => [
    for (final item in await _api.getList(
      ApiEndpoints.hostSlots(roomId),
      HostSlotDto.fromJson,
    ))
      item.toEntity(),
  ];

  @override
  Future<void> saveSlots(String roomId, List<HostSlot> slots) => _api.command(
    'PUT',
    ApiEndpoints.hostSlots(roomId),
    body: {
      'slots': [
        for (final slot in slots)
          {
            'id': slot.id,
            'start_minute': slot.startMinute,
            'hours': slot.hours,
            'price': slot.price.toJson(),
            'active': slot.active,
          },
      ],
    },
  );

  @override
  Future<Paged<Booking>> bookings({
    required bool pendingOnly,
    String? cursor,
  }) async {
    final page = await _api.getPage(
      ApiEndpoints.hostBookings,
      BookingDto.fromJson,
      query: {
        'status': pendingOnly ? enumToApi(BookingStatus.pendingHost) : null,
        'cursor': cursor,
        'limit': AppConstants.pageSize,
      },
    );
    return page.map((item) => item.toEntity());
  }

  @override
  Future<void> decide(String bookingId, {required bool accept}) => _api.command(
    'PUT',
    ApiEndpoints.hostBookingDecision(bookingId),
    body: {'decision': accept ? 'accept' : 'decline'},
  );

  Json _input(PropertyInput input) => {
    'name': input.name,
    'type': enumToApi(input.type),
    'description': input.description,
    'address': input.address,
    'city': input.city,
    'country': input.country,
  };
}

@Riverpod(keepAlive: true)
HostRepository hostRepository(Ref ref) =>
    HostRepositoryImpl(ref.watch(apiClientProvider));
