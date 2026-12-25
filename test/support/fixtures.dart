Map<String, Object?> moneyJson(int minor, [String currency = 'INR']) => {
  'amount_minor': minor,
  'currency': currency,
};

Map<String, Object?> userJson({List<String> roles = const ['traveller']}) => {
  'id': 'user-1',
  'name': 'Asha',
  'email': 'asha@example.com',
  'roles': roles,
};

Map<String, Object?> tokensJson([int version = 1]) => {
  'access_token': 'access-$version',
  'refresh_token': 'refresh-$version',
};

Map<String, Object?> sessionJson({List<String> roles = const ['traveller']}) =>
    {'user': userJson(roles: roles), 'tokens': tokensJson()};

Map<String, Object?> propertyJson([String id = 'p1']) => {
  'id': id,
  'name': 'Sea View House',
  'type': 'villa',
  'city': 'Goa',
  'country': 'India',
  'price_per_night': moneyJson(450000),
  'hourly_price_from': moneyJson(120000),
  'rating': 4.6,
  'review_count': 128,
  'latitude': 15.5,
  'longitude': 73.8,
};

Map<String, Object?> propertyDetailsJson([String id = 'p1']) => {
  'summary': propertyJson(id),
  'timezone': 'Asia/Kolkata',
  'description': 'A quiet house near the beach.',
  'amenities': ['Wi-Fi', 'Pool'],
};

Map<String, Object?> slotJson({
  required DateTime start,
  String id = 's1',
  int hours = 3,
  int available = 2,
}) => {
  'id': id,
  'room_id': 'r1',
  'room_name': 'Garden Room',
  'starts_at': start.toUtc().toIso8601String(),
  'ends_at': start.add(Duration(hours: hours)).toUtc().toIso8601String(),
  'price': moneyJson(120000),
  'available': available,
};

Map<String, Object?> quoteJson([String id = 'q1']) => {
  'id': id,
  'property_name': 'Sea View House',
  'timezone': 'Asia/Kolkata',
  'lines': [
    {'label': 'Garden Room', 'amount': moneyJson(120000)},
    {'label': 'Taxes', 'amount': moneyJson(14400)},
  ],
  'total': moneyJson(134400),
};

Map<String, Object?> bookingJson({
  String id = 'b1',
  String status = 'pending_payment',
  String paymentStatus = 'pending',
}) => {
  'id': id,
  'reference': 'TL-1001',
  'property_id': 'p1',
  'property_name': 'Sea View House',
  'timezone': 'Asia/Kolkata',
  'stay': {
    'kind': 'hourly',
    'slot_id': 's1',
    'starts_at': '2030-03-10T08:30:00Z',
    'ends_at': '2030-03-10T11:30:00Z',
  },
  'guests': 1,
  'rooms': 1,
  'total': moneyJson(134400),
  'status': status,
  'payment_status': paymentStatus,
};

Map<String, Object?> paymentJson([String status = 'pending']) => {
  'id': 'pay-1',
  'booking_id': 'b1',
  'status': status,
  'provider': 'razorpay',
  'provider_order_id': 'order-1',
  'public_key': 'key-1',
  'amount': moneyJson(134400),
};
