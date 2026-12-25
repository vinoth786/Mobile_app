# API contract the app expects

There was no backend or API description when the app was written, so this is the
contract the Flutter code **assumes**. Agree on it with the backend team before
connecting the two. Paths live in `lib/core/network/api_endpoints.dart`; fields
live in the `*_dto.dart` and repository files.

## Conventions

- JSON keys and enum values are `snake_case`.
- Success: `{"data": ..., "meta": {"next_cursor": "..." | null}}`.
- Error: `{"error": {"code": "slot_taken", "fields": {"name": "required"}}}`.
- Money: `{"amount_minor": 134400, "currency": "INR"}`, always in the smallest unit.
- Instants: RFC 3339 in UTC. Calendar dates: `yyyy-MM-dd` at the property.
- Lists that page accept `cursor` and `limit`.
- Unknown enum values are tolerated by the app; removed fields are not.

| Request header | Meaning |
|---|---|
| `Authorization` | `Bearer <access token>` when signed in |
| `X-Request-Id` | Correlation id; the same for all attempts of one request |
| `Idempotency-Key` | See below |
| `Accept-Language`, `X-Currency`, `X-Country`, `X-Timezone` | Independent user choices |
| `X-Client-Version`, `X-Client-Platform` | App version, `android` or `ios` |

| Status | Shown to the user as |
|---|---|
| 401 | Triggers one token refresh, then "sign in again" |
| 403, 404/410 | No access, not found |
| 409 | No longer available; checkout loads a new quote |
| 400, 422 | Check the details (`invalid_credentials` has its own message) |
| 413 | File too large |
| 408, 429, 502, 503, 504 | Reads are retried twice, writes never |

A wrong password must be **422 `invalid_credentials`**, not 401.

## What the backend must guarantee

The app cannot enforce any of these:

1. **Inventory.** `POST /v1/bookings` checks and reserves rooms or the slot in one
   transaction and answers 409 when they are gone. Slots of a room never overlap.
2. **Hourly rules.** One date, 3 to 6 hours, inside the property's booking window.
3. **Prices.** Totals come from the quote. The app sends only `quote_id`.
4. **Idempotency.** The same key and body returns the first result. The same key
   with another body is refused.
5. **Payment.** `succeeded` is set only after the signature or webhook of the
   provider was verified. The app never reports a payment as successful.
6. **Refresh tokens** rotate. Answer 400, 401 or 403 only if the token is really
   invalid: that signs the user out. Use 5xx for outages.
7. **Permissions** on every request. The route guard in the app is only comfort.
8. **Uploads**: check type, size and content again.

## Endpoints

### Account
| Endpoint | Body or answer |
|---|---|
| `POST /v1/auth/login` | `email`, `password` → `{user, tokens}` |
| `POST /v1/auth/register` | `name`, `email`, `password` → `{user, tokens}` |
| `POST /v1/auth/refresh` | `refresh_token` → `{access_token, refresh_token}` |
| `POST /v1/auth/logout` | `refresh_token` |
| `GET, PATCH /v1/me` | `{id, name, email, roles[], avatar_url}`; patch `name`, `avatar_upload_id` |
| `POST /v1/me/host` | Adds the host role → `{user, tokens}` |
| `PUT /v1/me/devices` | `push_token`, `platform`, `label` |

### Discovery
| Endpoint | Query and answer |
|---|---|
| `GET /v1/categories` | `[{id, label, property_type?, animation?}]` |
| `GET /v1/destinations` | `q` → `[{id, name, country, image_url?, stay_count?}]` |
| `GET /v1/properties` | `q, destination_id, types, kind, check_in, check_out, date, hours, guests, rooms` → page of summaries |
| `GET /v1/properties/featured` | Summaries |
| `GET /v1/properties/nearby` | `lat`, `lng` rounded to 2 decimals → summaries |
| `GET /v1/properties/{id}` | `{summary, timezone, description, photo_urls[], amenities[], address?, host_name?, video_url?}` |
| `GET /v1/properties/{id}/rooms` | `check_in`, `check_out` → `[{id, name, max_guests, available, price_per_night, thumbnail_url?}]` |
| `GET /v1/properties/{id}/hourly-slots` | `date`, `duration_hours` → `{slots[], booking_window_days}` |
| `GET /v1/properties/{id}/directions` | `from_lat`, `from_lng` → `{encoded_polyline}` |
| `GET /v1/properties/{id}/reviews` | Page of `{id, author_name, rating, comment, created_at}` |
| `GET /v1/experiences`, `/v1/food` | Page of `{id, title, city, image_url?, image_width?, image_height?, price_from?, rating?, duration_minutes?}` |
| `GET /v1/wishlist`, `PUT, DELETE /v1/wishlist/{id}` | Summaries |

Summary: `{id, name, type, city, country, thumbnail_url?, price_per_night?,
hourly_price_from?, rating?, review_count, latitude?, longitude?}`.
Slot: `{id, room_id, room_name, starts_at, ends_at, price, available}`.

### Booking and payment
| Endpoint | Body or answer |
|---|---|
| `POST /v1/quotes` | Draft → `{id, property_name, timezone, lines[{label, amount}], total, cancellation_policy?}` |
| `POST /v1/bookings` (key) | Draft and `quote_id` → booking |
| `GET /v1/bookings` | `scope` → page of bookings |
| `GET /v1/bookings/{id}` | Booking |
| `GET /v1/bookings/{id}/cancellation-quote` | `{refund_amount, fee}` |
| `POST /v1/bookings/{id}/cancel` (key) | `accepted_refund` |
| `GET /v1/bookings/{id}/refund` | `{amount, status, expected_by?}` |
| `PUT /v1/bookings/{id}/review` | `rating`, `comment` |
| `POST /v1/bookings/{id}/payments` (key) | Payment |
| `POST /v1/payments/{id}/confirm` | `order_id, payment_id, signature` → payment |
| `GET /v1/payments/{id}` | `{id, booking_id, status, provider, provider_order_id, public_key, amount}` |

Draft: `property_id, room_id, guests, rooms` plus `check_in, check_out` or
`slot_id, starts_at, ends_at`.
Booking `stay`: `{kind: "overnight", check_in, check_out}` or
`{kind: "hourly", slot_id, starts_at, ends_at}`.
Booking `status`: `pending_payment, pending_host, confirmed, completed,
cancelled, declined, expired`. Payment `status`: `pending, processing,
succeeded, failed, refunded, partially_refunded`.

### Notifications and files
| Endpoint | Body or answer |
|---|---|
| `GET /v1/notifications` | Page of `{id, title, body, created_at, is_read, link?}` |
| `PUT /v1/notifications/{id}/read` | |
| `POST /v1/uploads` | `purpose, content_type, content_length, checksum_sha256` → `{upload_id, url, headers, fields?}` |

With `fields` the app sends a multipart POST policy, otherwise a pre-signed PUT.
FCM messages carry an optional `data.link`, such as `/trips/{id}`, and should use
the Android channel `bookings`.

### Host (all under `/v1/host`)
| Endpoint | Body or answer |
|---|---|
| `GET /dashboard` | `{pending_requests, upcoming_stays, occupancy_percent, month_earnings}` |
| `GET, POST /properties` (key on POST), `PATCH /properties/{id}` | `{name, type, description, address, city, country}`; patch also `document_upload_id`, `status` |
| `POST /properties/{id}/photos`, `PUT /properties/{id}/video` | `upload_ids`; `video_upload_id, poster_upload_id?` |
| `GET, POST /properties/{id}/rooms` (key on POST) | `{name, max_guests, units, price_per_night}` |
| `GET, PUT /rooms/{id}/calendar` | `from, to` → days; put `{date, available, price, closed}` |
| `GET, PUT /rooms/{id}/hourly-slots` | `{slots: [{id, start_minute, hours, price, active}]}`, replaces all |
| `GET /bookings`, `PUT /bookings/{id}/decision` | `status` filter; `decision: accept | decline` |
| `GET /earnings` | `{available, pending, payouts[{date, amount, status}], payout_account_label?}` |
| `GET /reviews` | Page of reviews |
