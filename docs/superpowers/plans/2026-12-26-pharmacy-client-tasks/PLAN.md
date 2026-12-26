# Pharmacy App: Terms, Privacy, Support and Daily Reminders

> **For agentic workers:** use superpowers:executing-plans to work through this task by task.

**Goal:** add to the pharmacy app the features already built in the job seeker app (Pharmacist):

1. A required "I agree to the Terms of Use and Privacy Policy" checkbox on registration.
2. Terms and Privacy Policy screens, in English and Arabic, also reachable from Settings.
3. A Customer Support screen in Settings that opens WhatsApp.
4. Three local reminders a day that open the app when tapped, with a Settings switch.

**Approach:** the `reference/` folder next to this file holds working code with no state management, routing or localization package, so it fits GetX, Bloc or anything else. You copy the files, then wire them into your app.

**Tested with:** Flutter 3.32.0 on Android. The reference code analyzes clean and its 7 tests pass. **iOS has not been built or run.**

## Before you start

Get answers from the app owner:

- [ ] **Who uses this app?** This decides the reminder texts (Task 5). It also matters if this app has no registration screen: then skip Task 2.
- [ ] **App name.** The legal texts say **MedAlly**.
- [ ] **Support WhatsApp number** (with country code), **official email**, **Terms "Last Updated" date**. These go in `client_info.dart`. Until then the support button stays disabled and the Terms show `[Insert Date]` and `[Insert Official Email]`.
- [ ] **Arabic legal text.** The Arabic version is our own translation of the client's English. The client, ideally with a lawyer, should approve it.
- [ ] **Paid subscriptions** are planned for later. The Terms already include a subscription and refund policy.

## Task 1: Packages and shared files

- [ ] Add to `pubspec.yaml`:

```yaml
dependencies:
  flutter_local_notifications: ^20.1.0
  timezone: ^0.10.1
  flutter_timezone: ^5.1.1
  shared_preferences: ^2.5.3   # keep your version if already present
  url_launcher: ^6.3.2         # keep your version if already present
```

Keep the major versions. The notification plugin changes its API between them.

- [ ] Copy these from `reference/` into your app, and fix the relative imports if you split them across folders:

| File | What it is |
|---|---|
| `client_info.dart` | The three values from the client |
| `legal_content.dart` | Terms and Privacy, English and Arabic |
| `legal_view.dart` | Screen for one document |
| `terms_agreement.dart` | Checkbox row |
| `support_view.dart` | Support card |
| `reminder_notification_service.dart` | Reminder scheduling |

- [ ] Add the strings from `strings_en.json` and `strings_ar.json` to your localization files (ARB or translation maps).- [ ] Copy `widgets_test.dart` and `reminder_notification_service_test.dart` into `test/`, fix the imports, and run `flutter test`. Expected: 7 tests pass.
- [ ] Commit.

## Task 2: Required checkbox on registration

- [ ] Keep two fields in your register state: `acceptedTerms` and `showTermsError`, both `false`.
- [ ] Put `TermsAgreement` above the Sign Up button. In `onChanged`, set `acceptedTerms`, and clear `showTermsError` when it becomes true.
- [ ] On submit, check the form **and** the box, so both errors show together:

```dart
final isFormValid = formKey.currentState!.validate();
showTermsError = !acceptedTerms;   // then refresh the UI
if (!isFormValid || !acceptedTerms) return;
// call the register API
```

- [ ] `onTapTerms` and `onTapPrivacy` open the two screens from Task 3.
- [ ] Check: submit unticked, no API call and a red message. Tick it, the message goes and sign up runs.
- [ ] Commit.

## Task 3: Terms and Privacy screens

- [ ] Add two routes:

```dart
LegalView(
  title: /* termsAndConditions */,
  englishContent: LegalContent.termsEn,
  arabicContent: LegalContent.termsAr,
)

LegalView(
  title: /* privacyPolicy */,
  englishContent: LegalContent.privacyPolicyEn,
  arabicContent: LegalContent.privacyPolicyAr,
)
```

- [ ] Add both to Settings.
- [ ] Restyle `LegalView` with your scaffold and text styles.
- [ ] Check: each screen shows only its own document. With the app in Arabic, the text is Arabic and right to left. Do not add a language switch for this; that comes later.
- [ ] Commit.

## Task 4: Customer support

- [ ] Add a route and a Settings item:

```dart
SupportView(
  whatsappNumber: ClientInfo.supportWhatsapp,
  title: /* customerSupport */,
  heading: /* contactUsOnWhatsapp */,
  description: /* supportDescription */,
  comingSoonLabel: /* supportComingSoon */,
  buttonLabel: /* openWhatsappChat */,
  failureLabel: /* couldNotOpenWhatsapp */,
)
```

- [ ] Write the number with the country code and no leading zero: `201100000000`, not `01100000000`.
- [ ] Check with a test number that WhatsApp opens, then set it back to empty if the real one hasn't arrived.
- [ ] Commit.

## Task 5: Daily reminders

### 5.1 Texts

The strings files hold the job seeker texts. If your users are **pharmacies who hire**, use these instead:

| Time | Title | Body |
|---|---|---|
| 9:00 | Good morning ☀️ | Check for new applicants and keep your job posts up to date. |
| 15:00 | Candidates may be waiting 👥 | Take a minute to review the latest applications. |
| 21:00 | Before the day ends 🌙 | Need more staff? Post a job in a few minutes. |

| الوقت | العنوان | النص |
|---|---|---|
| 9:00 | صباح الخير ☀️ | تابع المتقدمين الجدد وحدّث إعلانات الوظائف. |
| 15:00 | قد يكون هناك مرشحون في انتظارك 👥 | خذ دقيقة لمراجعة أحدث الطلبات. |
| 21:00 | قبل أن ينتهي يومك 🌙 | تحتاج إلى موظفين؟ انشر وظيفة خلال دقائق. |

### 5.2 Start the service

- [ ] Create **one** instance and register it in your DI (GetX, get_it or other):

```dart
final reminders = ReminderNotificationService([
  DailyReminder(id: 101, hour: 9, title: /* morning */, body: /* morning */),
  DailyReminder(id: 102, hour: 15, title: /* afternoon */, body: /* afternoon */),
  DailyReminder(id: 103, hour: 21, title: /* evening */, body: /* evening */),
]);
```

The texts are fixed when the instance is created, so create it after localization is ready, and recreate it if the language changes.

- [ ] Call `unawaited(reminders.sync())` once after the first frame. It never throws; failures go to `dart:developer` `log`, which shows in DevTools and **not** in `adb logcat`.
- [ ] Connect the Settings switch: read it with `await reminders.isEnabled()`, write it with `reminders.setEnabled(value)`.
- [ ] No tap handler is needed. Tapping a notification opens the app.

### 5.3 Android

- [ ] Copy `reference/ic_notification.xml` to `android/app/src/main/res/drawable/`.
- [ ] Copy `reference/keep.xml` to `android/app/src/main/res/raw/`. Without it, release builds can remove the icon.
- [ ] In `android/app/build.gradle.kts`:

```kotlin
android {
    compileOptions {
        isCoreLibraryDesugaringEnabled = true   // add this line
    }
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}
```

- [ ] In `android/app/src/main/AndroidManifest.xml`, above `<application>`:

```xml
<uses-permission android:name="android.permission.POST_NOTIFICATIONS" />
<uses-permission android:name="android.permission.RECEIVE_BOOT_COMPLETED" />
<!-- On-time reminders. The user grants it under "Alarms & reminders". -->
<uses-permission android:name="android.permission.SCHEDULE_EXACT_ALARM" />
```

Do not use `USE_EXACT_ALARM`. Google Play limits it to alarm and calendar apps.

- [ ] Inside `<application>`:

```xml
<receiver
    android:name="com.dexterous.flutterlocalnotifications.ScheduledNotificationReceiver"
    android:exported="false" />
<receiver
    android:name="com.dexterous.flutterlocalnotifications.ScheduledNotificationBootReceiver"
    android:exported="false">
    <intent-filter>
        <action android:name="android.intent.action.BOOT_COMPLETED"/>
        <action android:name="android.intent.action.MY_PACKAGE_REPLACED"/>
        <action android:name="android.intent.action.QUICKBOOT_POWERON" />
        <action android:name="com.htc.intent.action.QUICKBOOT_POWERON"/>
    </intent-filter>
</receiver>
```

### 5.4 iOS

- [ ] In `ios/Runner/AppDelegate.swift`, before `GeneratedPluginRegistrant.register(with: self)`:

```swift
UNUserNotificationCenter.current().delegate = self as UNUserNotificationCenterDelegate
```

- [ ] Build and test on a Mac. This part is untested.

### 5.5 Test on Android

- [ ] Run the app. Allow notifications, then switch on **Alarms & reminders** on the screen that opens.
- [ ] Check the alarms. Expected: three lines, each with `window=0`:

```bash
adb shell dumpsys alarm | grep -A6 "RTC_WAKEUP.*YOUR.APPLICATION.ID}" | grep origWhen
```

- [ ] Press **Home**. Do not stop the run from the IDE: a force stop deletes all alarms.
- [ ] Turn off automatic date and time, set the clock to 14:59. Expected: the 15:00 reminder arrives at 15:00.
- [ ] Tap it. Expected: the app opens.
- [ ] Turn automatic time back on, then close and reopen the app.
- [ ] Build and run a **release** build and check that the icon still shows.
- [ ] Commit.

## Behaviour to expect

- If the user refuses "Alarms & reminders", reminders still arrive, up to 1 hour late. The app asks once, and again if the user turns the switch off and on.
- The permission screen opens with no explanation. A short message before it may help more users accept.
- After a force stop, reminders return the next time the app is opened. Some phone brands force stop apps swiped away from recents.
- Restarting the phone should restore the reminders, but this has not been tested.

## Needed before publishing to the stores

Not part of this work, but both stores require them:

- [ ] A public web link to the Privacy Policy. GitHub Pages, Firebase Hosting or Google Sites work if there is no website.
- [ ] A way to delete the account inside the app. Google Play also asks for a web link for deletion requests.
