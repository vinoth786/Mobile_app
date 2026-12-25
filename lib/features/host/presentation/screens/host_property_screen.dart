import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/router/routes.dart';
import 'package:travluv/core/constants/app_constants.dart';
import 'package:travluv/core/errors/app_failure.dart';
import 'package:travluv/core/errors/failure_message.dart';
import 'package:travluv/core/media/media_rules.dart';
import 'package:travluv/core/media/media_service.dart';
import 'package:travluv/core/media/upload_service.dart';
import 'package:travluv/core/utils/formatters.dart';
import 'package:travluv/features/host/data/repositories/host_repository_impl.dart';
import 'package:travluv/features/host/domain/entities/host_entities.dart';
import 'package:travluv/features/host/presentation/providers/host_providers.dart';
import 'package:travluv/features/host/presentation/providers/photo_upload_controller.dart';
import 'package:travluv/features/host/presentation/screens/host_properties_screen.dart';
import 'package:travluv/features/host/presentation/widgets/room_form.dart';
import 'package:travluv/shared/components/app_button.dart';
import 'package:travluv/shared/components/app_dialogs.dart';
import 'package:travluv/shared/components/app_states.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';
import 'package:travluv/shared/widgets/image_gallery.dart';
import 'package:travluv/shared/widgets/responsive.dart';

/// Hub for one listing: photos, verification, rooms, calendar and slots.
class HostPropertyScreen extends ConsumerWidget {
  const HostPropertyScreen({required this.propertyId, super.key});

  final String propertyId;

  Future<void> _pickPhotos(WidgetRef ref, int existing) async {
    final uploads = ref.read(
      photoUploadControllerProvider(propertyId).notifier,
    );
    final files = await ref
        .read(mediaServiceProvider)
        .pickImages(limit: AppConstants.maxPropertyPhotos - existing);
    await uploads.upload(files);
  }

  Future<void> _takePhotos(BuildContext context, WidgetRef ref) async {
    final uploads = ref.read(
      photoUploadControllerProvider(propertyId).notifier,
    );
    final files = await context.push<List<File>>(AppRoutes.hostCamera);
    await uploads.upload(files ?? const []);
  }

  Future<void> _addVideo(BuildContext context, WidgetRef ref) async {
    final media = ref.read(mediaServiceProvider);
    final uploads = ref.read(uploadServiceProvider);
    final repository = ref.read(hostRepositoryProvider);
    final video = await media.pickVideo();
    if (video == null) return;
    final poster = await media.videoThumbnail(video);
    final videoId = await uploads.upload(
      video,
      kind: MediaKind.video,
      purpose: UploadPurpose.propertyVideo,
    );
    final posterId = poster == null
        ? null
        : await uploads.upload(
            poster,
            kind: MediaKind.image,
            purpose: UploadPurpose.propertyPhoto,
          );
    await repository.setVideo(
      propertyId,
      videoUploadId: videoId,
      posterUploadId: posterId,
    );
    if (context.mounted) context.showMessage(context.l10n.videoAdded);
  }

  Future<void> _verify(BuildContext context, WidgetRef ref) async {
    final uploads = ref.read(uploadServiceProvider);
    final repository = ref.read(hostRepositoryProvider);
    final document = await ref.read(mediaServiceProvider).pickDocument();
    if (document == null) return;
    final id = await uploads.upload(
      document,
      kind: MediaKind.document,
      purpose: UploadPurpose.hostDocument,
    );
    await repository.submitForReview(propertyId, id);
    if (!context.mounted) return;
    ref.invalidate(hostPropertiesProvider);
    context.showMessage(context.l10n.listingInReview);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final properties = ref.watch(hostPropertiesProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.manageProperty)),
      body: AsyncView(
        value: properties,
        onRetry: () => ref.invalidate(hostPropertiesProvider),
        builder: (items) {
          final property = items
              .where((item) => item.id == propertyId)
              .firstOrNull;
          if (property == null) {
            return ErrorState(
              error: const AppFailure.notFound(),
              onRetry: () => ref.invalidate(hostPropertiesProvider),
            );
          }
          final photoCount = property.photoUrls.length;
          final canAddPhotos = photoCount < AppConstants.maxPropertyPhotos;
          return ReadableBody(
            children: [
              ImageGallery(urls: property.photoUrls),
              Text(property.name, style: context.text.headlineSmall),
              Text(listingStatusLabel(l10n, property.status)),
              _UploadList(propertyId: propertyId),
              if (canAddPhotos) ...[
                AppButton(
                  label: l10n.addPhotos,
                  icon: LucideIcons.images,
                  onPressed: () => _pickPhotos(ref, photoCount),
                ),
                AppButton(
                  label: l10n.takePhotos,
                  icon: LucideIcons.camera,
                  style: AppButtonStyle.outlined,
                  onPressed: () => _takePhotos(context, ref),
                ),
              ],
              AppButton(
                label: l10n.addVideo,
                icon: LucideIcons.video,
                style: AppButtonStyle.outlined,
                onPressed: () => _addVideo(context, ref),
              ),
              AppButton(
                label: l10n.editProperty,
                icon: LucideIcons.pencil,
                style: AppButtonStyle.outlined,
                onPressed: () =>
                    context.push(AppRoutes.hostEditProperty(propertyId)),
              ),
              if (property.status == ListingStatus.draft)
                AppButton(
                  label: l10n.submitDocument,
                  icon: LucideIcons.fileCheck,
                  style: AppButtonStyle.accent,
                  onPressed: () => _verify(context, ref),
                ),
              const Divider(),
              _Rooms(propertyId: propertyId),
            ],
          );
        },
      ),
    );
  }
}

class _UploadList extends ConsumerWidget {
  const _UploadList({required this.propertyId});

  final String propertyId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = photoUploadControllerProvider(propertyId);
    return Column(
      children: [
        for (final item in ref.watch(provider))
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: item.error == null
                ? LinearProgressIndicator(value: item.progress)
                : Text(failureMessage(context.l10n, item.error!)),
            trailing: item.error == null
                ? null
                : IconButton(
                    tooltip: context.l10n.retry,
                    icon: const Icon(LucideIcons.rotateCw),
                    onPressed: () => ref.read(provider.notifier).retry(item),
                  ),
          ),
      ],
    );
  }
}

class _Rooms extends ConsumerWidget {
  const _Rooms({required this.propertyId});

  final String propertyId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final formatters = ref.watch(formattersProvider);
    final provider = hostRoomsProvider(propertyId);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.rooms, style: context.text.titleLarge),
        AsyncView(
          value: ref.watch(provider),
          onRetry: () => ref.invalidate(provider),
          builder: (rooms) => Column(
            children: [
              for (final room in rooms)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(room.name),
                  subtitle: Text(
                    '${l10n.roomCount(room.units)} · '
                    '${l10n.pricePerNight(formatters.money(room.pricePerNight))}',
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: l10n.calendar,
                        icon: const Icon(LucideIcons.calendarDays),
                        onPressed: () =>
                            context.push(AppRoutes.hostCalendar(room.id)),
                      ),
                      IconButton(
                        tooltip: l10n.hourlySlots,
                        icon: const Icon(LucideIcons.clock),
                        onPressed: () =>
                            context.push(AppRoutes.hostSlots(room.id)),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
        AppButton(
          label: l10n.addRoom,
          icon: LucideIcons.plus,
          style: AppButtonStyle.outlined,
          onPressed: () => showAppSheet<void>(
            context,
            title: l10n.addRoom,
            builder: (_) => RoomForm(propertyId: propertyId),
          ),
        ),
      ],
    );
  }
}
