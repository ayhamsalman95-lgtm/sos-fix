/// Local photograph registry for service cards.
///
/// Maps a service ID from `mock_services.dart` to a bundled asset path under
/// `assets/images/services/`. A service without an entry shows the icon
/// design instead.
///
/// Rules for adding an entry:
/// * The file must exist in `assets/images/services/`.
/// * Its source, license, and usage permission must be recorded in
///   `docs/SERVICE_PHOTO_CREDITS.md`.
///
/// Registering a path does NOT prove the file exists. ServiceCard handles a
/// missing or unreadable file by falling back to the icon design.
///
/// The registry is intentionally empty: no photographs have been added yet.
const Map<String, String> servicePhotoRegistry = <String, String>{};

/// Returns the asset path registered for [serviceId], or null when none is
/// registered. The file itself is not checked here.
String? servicePhotoAssetFor(
  String serviceId, {
  Map<String, String> registry = servicePhotoRegistry,
}) {
  return registry[serviceId];
}
