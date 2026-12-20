# VYORA Android starter

This is the first Flutter UI prototype for VYORA.

## Included
- Hindi phone-number entry screen
- Demo-only OTP step (does NOT send or verify a real SMS)
- Home screen with Home, Videos, Shop and Profile tabs
- Demo upload/shop actions

## Run on a computer
1. Install Flutter and Android Studio.
2. Create a project: `flutter create vyora`
3. Replace `vyora/lib/main.dart` with this package's `lib/main.dart`.
4. Replace `pubspec.yaml` with this package's `pubspec.yaml`.
5. In the project folder run:
   - `flutter pub get`
   - `flutter run`

## Important next steps
Before real users can register or upload content, integrate Firebase Phone Authentication,
a database, secure media storage, moderation/reporting, privacy policy and terms.
Payments and creator earnings need a compliant payment provider and clear eligibility rules.
This prototype does not upload videos, process payments, store user accounts, or send real OTPs.
