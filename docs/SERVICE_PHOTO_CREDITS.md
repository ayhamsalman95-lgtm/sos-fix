# SOS FIX — Service Photo Credits and Usage Manifest

This file records the source and usage rights for every photograph bundled
with SOS FIX. Keep one row per file. No photographs have been added yet.

## Requirements for every photograph

- Real, professional photograph of a technician or a realistic scene for the
  service. No illustrations, cartoons, or AI-generated images.
- Commercial use permitted in a published mobile app, with a written license
  from the source (or a commissioned shoot with a signed agreement).
- Any identifiable person needs a signed **model release** covering commercial
  use in an app. Note "not required" only when no person is identifiable.
- No visible third-party logos or trademarks (vehicle badges, appliance or
  brand names, store signs) unless permission is recorded.
- Square 1:1 crop, about 400×400 px, JPEG, under about 150 KB.
- File name equals the service ID, for example `electricity.jpg`.

## Manifest

| File | Service ID | Source (URL or studio) | License / agreement | Date obtained | Model release | Trademarks checked | Notes |
|------|-----------|------------------------|---------------------|---------------|---------------|--------------------|-------|
| _(none yet)_ | | | | | | | |

## Registration checklist (per photo)

1. File saved in `assets/images/services/<service_id>.jpg`.
2. Row added to the manifest above.
3. Entry added to `servicePhotoRegistry` in `lib/data/service_photos.dart`.
4. `flutter analyze`, `flutter test`, and `flutter build web` run.
5. Visually checked in light and dark themes, Arabic RTL.

## Removing a photo

Remove the file, its manifest row, and its registry entry together. The
service then falls back to its icon design.
