# QA report: Pharmacist job-finder app

## 1. Scope
The whole app under `lib/`: auth, onboarding, profile setup, home, search, saved, job details, notifications, profile and editors, settings, legal, core.

## 2. Method
The audit was static code reading in three areas; the fixes were then tested as listed under Verification. Anything that depends on server behaviour is under **Needs live check**.

Baseline before changes: `flutter analyze lib test` 1 info; `flutter test` 11 passed, 1 file failing to load (`test/widget_test.dart` has no `main`).

## 3. Summary
| Priority | Total | ✅ Fixed | ⚠️ Partly | ⏸ Open | ❌ Not fixed |
|---|---|---|---|---|---|
| Highest | 8 | 8 | 0 | 0 | 0 |
| High | 17 | 17 | 0 | 0 | 0 |
| Medium | 22 | 20 | 0 | 2 | 0 |
| Low | 32 | 31 | 0 | 1 | 0 |
| **All** | **79** | **76** | **0** | **3** | **0** |

Paths below are relative to `lib/app/`.

## 4. Highest

| ID | Problem and scenario | Where | Fix | Status |
|---|---|---|---|---|
| QA-01 | Opening the app offline or during a server error logs the user out: any profile-load failure deletes the token. | data/services/auth_service.dart `onInitApp` | Log out only on 401; otherwise keep the token and offer retry. | ✅ Fixed |
| QA-02 | Login, register and other calls can fail with no message: `body["message"]` is read without a type or null check (HTML 502, body without `message`). | data/providers/* (32 sites), auth_service.dart | One safe parser with a localized fallback; always show something. | ✅ Fixed |
| QA-03 | Failed loads look like real empty data on Home, Saved, Notifications and Job details; no retry. | home_controller, saved_jobs_controller, notifications_view, job_details_controller | Error state with Retry, distinct from empty. | ✅ Fixed |
| QA-04 | A failed profile load looks like an empty profile, and saving from an editor then overwrites server data. | auth_service `getProfileData`, profile_view, edit_* controllers | Return success/failure; error view; never save before a successful load. | ✅ Fixed |
| QA-05 | A failed filter search shows the old results under the new filter chips. | job_search_controller | Clear results and show error with Retry. | ✅ Fixed |
| QA-06 | Home shows "0% complete" while the profile is not loaded. | home_view, complete_data_progress_widget | Hide the card until loaded. | ✅ Fixed |
| QA-07 | Every user sees a hardcoded 4-star rating on their profile; review stars round 3.2 up to 4. | profile_header_widget:73, rating_widget:77 | Client decision: five empty stars in version 1, real ratings in version 2. Review stars now show fractions. | ✅ Fixed |
| QA-08 | Terms and Privacy show "[Insert Date]" and "[Insert Official Email]"; support number is empty. | core/values/client_info.dart | Email, support number and date (December 26, 2026) added. Change the date whenever the Terms change. | ✅ Fixed |

## 5. High

| ID | Problem and scenario | Where | Fix | Status |
|---|---|---|---|---|
| QA-09 | Failed lookups (cities, universities, skills, …) look like empty lists and block profile setup; Filter then drops the applied filters. | education/profile_details/set_filter/edit_* controllers | Error with retry; keep existing selections; disable Apply/Save while loading. | ✅ Fixed |
| QA-10 | Changing university or city keeps the old child list and value, so a mismatched pair can be saved; debug builds assert. | education_details, profile_details, edit_education, edit_about_me, form_dropdown | Clear child list first, key the dropdown, ignore stale responses. | ✅ Fixed |
| QA-11 | "Current position" is pre-checked in setup, lost when the current job is not last, and moves to another job on delete. | experience_details_controller, edit_work_experience_data_controller | Start unset, shift the index on removal. | ✅ Fixed |
| QA-12 | The "no internet" dialog can pop the user's screen on reconnect and can open twice. | internet_connectivity_service, app_provider | One owner; close only that dialog. | ✅ Fixed |
| QA-13 | "Update now" on splash leaves the app stuck on splash. | splash_view, splash_controller | Continue on `onUpdate`. | ✅ Fixed |
| QA-14 | Production flavor has an empty base URL. | flavors.dart | Owner decision: one server for every flavor, `https://jobfindertest.runasp.net`. | ✅ Fixed |
| QA-15 | `Get.back()` closes an open snackbar instead of the screen/sheet: editors stay open after save, filter and apply flows misbehave. | all save handlers, set_filter, job_details, success_dialog | Close snackbars before popping. | ✅ Fixed |
| QA-16 | Apply sends on one tap, the notes validator never runs, and works before details load. | job_details_controller, apply_job_bottom_sheet | Validate the form; disable until loaded; guard double tap. | ✅ Fixed |
| QA-17 | An older search response can overwrite a newer one. | job_search_controller | Request sequence id. | ✅ Fixed |
| QA-18 | Company gallery never appears: the list is never parsed. | pharmacy_details_model | Parse it. Key name is a live check (L-2). | ✅ Fixed |
| QA-19 | Last certificate or all skills cannot be removed; Save does nothing or shows a wrong message. | edit_certificates, edit_skills | Removing the last certificate now saves an empty list. Skills still require at least one. | ✅ Fixed |
| QA-20 | Double-tapping certificate delete removes two, without confirmation. | edit_certificates_controller, certificate_card | Confirm; remove both lists together and update at once. | ✅ Fixed |
| QA-21 | Certificate upload always fails on iOS (`FileType.custom` without extensions). | core/utliz/upload_files_util | Pass an extension list. | ✅ Fixed |
| QA-22 | Raw translation keys on screen (`SomethingWentWrong`, `TryAgain`, …). | core/values/localization/langs | Add the keys and a completeness test. | ✅ Fixed |
| QA-23 | A valid `+20…` phone number is rejected and can block saving About Me. | core/helpers/string_validators | Accept `+` with any country code. | ✅ Fixed |
| QA-24 | Auth and password buttons have no double-tap guard: two OTP mails, double verify. | forget_password/*, change_password | Return early while loading. | ✅ Fixed |
| QA-25 | Session expiry is handled once per provider; a second 401 does not log out. | app_provider | Call logout on each 401. | ✅ Fixed |

## 6. Medium

| ID | Problem | Where | Fix | Status |
|---|---|---|---|---|
| QA-26 | Server reason replaced by a generic error. | change/reset password, setup and edit save handlers | Show `ApiException.message`. | ✅ Fixed |
| QA-27 | A rejected OTP (`success:false`) is silent. | confirm_otp_controller | Show the message. | ✅ Fixed |
| QA-28 | JWT and passwords are written to debug logs; one payload is logged in release. | secure_storage_service, app_provider, job_experience_provider | Redact; debug only. | ✅ Fixed |
| QA-29 | Old-password field enforces new-password rules. | change_password_view | Require non-empty only. | ✅ Fixed |
| QA-30 | "Remember me" does nothing. | login/register controllers | Unchecked: the token is kept in memory only. The box now starts checked. | ✅ Fixed |
| QA-31 | Notification switch shows ON when the OS blocks notifications. | settings_controller, reminder service | Reflect the real result. | ✅ Fixed |
| QA-32 | Experience dates show raw ISO timestamps. | experience controllers | Format the field text only. | ✅ Fixed |
| QA-33 | Arabic cannot be selected and is mostly untranslated. | language_service, langs/ar | **Owner decision.** | ⏸ Waiting (owner) |
| QA-34 | Notification "Delete" and card tap do nothing. | notification_card | **Owner: no delete endpoint exists.** | ⏸ Waiting (owner) |
| QA-35 | Apply has no progress indicator and can fail silently. | job_details_controller, apply sheet | Loading state and fallback message. | ✅ Fixed |
| QA-36 | Salary filter says "10K" for an hourly rate; labels round, request truncates. | set_filter_view, job_filter_state | Drop "K"; round consistently. | ✅ Fixed |
| QA-37 | "Employee size: null". | about_company_widget | Hide empty rows. | ✅ Fixed |
| QA-38 | Bookmark state can disagree after overlapping actions. | save_job_mixin, job_details_controller | Do not apply a server value while a toggle is pending. | ✅ Fixed |
| QA-39 | Certificate "Add" double tap duplicates it and closes two screens. | edit_certificates_controller | Busy guard. | ✅ Fixed |
| QA-40 | Uploads have no size or type limit. | certificate and photo pickers | Set limits. | ✅ Fixed |
| QA-41 | Adding a skill has no guard and fails silently. | edit_skills_controller | Guard and message. | ✅ Fixed |
| QA-42 | Experience rows delete on one tap. | edit_job_experience_item_widget | Confirm dialog. | ✅ Fixed |
| QA-43 | No double-submit guard on editor and setup save buttons. | edit_* and complete_user_date | Return early while saving. | ✅ Fixed |
| QA-44 | A failed refresh after a successful save leaves stale data that a later save writes back. | auth_service, profile_controller | Mark stale; reload before editing. | ✅ Fixed |
| QA-45 | Email is validated trimmed but sent untrimmed; blank-space names pass. | validators, auth controllers | Trim before send and validate. | ✅ Fixed |
| QA-46 | Filter lookups: city and position level cannot be cleared. | set_filter_view | Add Reset. | ✅ Fixed |
| QA-47 | Missing gender is preselected as Male and saved. | profile_details, edit_about_me | Owner tested it: the saved selection shows correctly. No change. | ✅ Closed (tested by owner) |

## 7. Low

| ID | Problem | Where | Status |
|---|---|---|---|
| QA-48 | Same stock image on every notification | notification_card | ✅ Fixed |
| QA-49 | Hourly rate, bonus, workplace type, position not shown in details | about_job_widget | ✅ Fixed |
| QA-50 | Lone "•" when city is null; header can overflow | job_header_widget | ✅ Fixed |
| QA-51 | "Workers Reviews" title repeats per review | about_company_widget | ✅ Fixed |
| QA-52 | Website without `http(s)://` not tappable | about_company_widget | ✅ Fixed |
| QA-53 | Hardcoded English "y ex.", "/Hr" | job_card_widget | ✅ Fixed |
| QA-54 | Small bookmark tap target | job_card_widget | ✅ Fixed |
| QA-55 | Button text forced right-to-left | App_button | ✅ Fixed |
| QA-56 | `App_button.dart` imported as `app_button.dart` (breaks case-sensitive CI) | title_message_dialog | ✅ Fixed |
| QA-57 | Dates older than 24 h omit the year; "1 mins ago" | date_formatter | ✅ Fixed |
| QA-58 | Reminders keep firing after logout | auth_service | ✅ Fixed |
| QA-59 | Controllers and focus nodes not disposed; listener added per build | auth/setup controllers, app_textfield | ✅ Fixed |
| QA-60 | Back and Skip active while a setup step saves | complete_user_date_controller | ✅ Fixed |
| QA-61 | A fresh graduate can only Skip step 3 | job_experience_item_widget | ✅ Fixed |
| QA-62 | ID hint has 12 digits (14 required); experience hint "+3" cannot be typed | app_constants | ✅ Fixed |
| QA-63 | Profile cards show only the first experience and certificate, no "Present" | profile widgets | ✅ Fixed |
| QA-64 | Certificate shows generated filename or "unknown" | certificate_card | ✅ Fixed |
| QA-65 | Millisecond filenames can collide; decoded files never deleted | upload_files_util | ✅ Fixed |
| QA-66 | Editors discard unsaved changes without warning | all editors | ✅ Fixed |
| QA-67 | Abandoned certificate draft reappears | add_certificate_view | ✅ Fixed |
| QA-68 | Start-date picker opens on today, not the saved date | experience editors | ✅ Fixed |
| QA-69 | Lookup caches are static (not refreshed on logout or language change) | edit controllers | ✅ Fixed |
| QA-70 | Preview image: no pinch zoom, no broken-image fallback | preview_image_view | ✅ Fixed |
| QA-71 | `filePath`/photo decode has no guard for URLs or bad data | upload_files_util | ✅ Fixed |
| QA-72 | No pull-to-refresh on Home, Saved, empty Notifications | views | ✅ Fixed |
| QA-73 | No in-app account deletion (store policy) | settings | ⏸ Waiting (owner, backend) |
| QA-74 | iOS `Info.plist` may lack photo usage description | ios | ✅ Fixed |
| QA-75 | Android auto-backup not disabled with secure storage | android | ✅ Fixed |
| QA-76 | `withOpacity` deprecation | confirm_otp_view | ✅ Fixed |
| QA-77 | `test/widget_test.dart` is empty and fails the run | test | ✅ Fixed |
| QA-78 | Empty "Requirements" heading (found in smoke test) | about_job_widget | ✅ Fixed |
| QA-79 | Job type shows raw "FullTime" (found in smoke test) | about_job_widget | ✅ Fixed |

## 8. Needs live check
- **L-1 (check first):** `reset-password` receives only email and new password, no OTP token. Call it without confirming an OTP; the server must refuse, or any account can be taken over.
- L-2: gallery key name and shape.
- L-3: does a wrong current password return 401? The app would log out.
- L-4: can `workExperience`, `certificates`, `skills` be null for new users?
- L-5: do any successful calls return 204 or an empty body?
- L-6: does `/api/SavedJobs` return `isSaved`?
- L-7: timestamps have no timezone (seen in the notifications reply, e.g. `2026-12-26T14:01:01.5377998`). Are they UTC? If so, "x hours ago" is off by the local offset.
- L-8: do the update endpoints replace the whole list, and accept an empty one?
- L-9: what are `filePath` and `profilePicture` (base64 or URL)? Does `profilePicture: null` delete the photo?
- L-10: duplicate applications, incomplete-profile applications, pagination, hourly-rate range.

## 9. What is left
1. Owner: QA-33 (Arabic), QA-34 (notification actions), QA-73 (account deletion).
2. Backend: QA-73, and the questions in section 8, starting with L-1.

## 10. Fix log

Each finding has its status in the tables above. Notes on the ones still open are below.

### Waiting
| ID | Waiting for |
|---|---|
| QA-33 | Owner: ship Arabic? It needs a language switch and the missing translations. |
| QA-34 | Owner: what should notification "Delete" and tap do? |
| ~~QA-48~~ | Done: the owner asked for the MedAlly logo on every notification (the server sends no image). |
| QA-73 | Owner and backend: in-app account deletion. |

L-1 (password reset without an OTP token) is left as it is for now, by owner decision.

### Choices made while fixing (please confirm)
- Apply now requires notes (blank is rejected).
- QA-14: a production build now talks to the test server, so real users' data would go there.
- Uploads are limited to 10 MB.
- Reminders pause on logout and resume on sign-in, so someone who never signs in gets none.
- iOS swipe-back is disabled on the profile editors so changes cannot be dropped by accident.
- QA-07 (client decision): version 1 shows five empty stars on the profile; version 2 will connect real ratings.
- Android auto-backup is turned off (QA-75).
- The company gallery reads `gallery` or `gallrey` as a list of URLs (L-2).
- New Arabic strings need a native-speaker check.

### Found by review after fixing, and fixed
- The offline dialog appeared only once per session (introduced by the QA-12 fix).
- A forced update could be skipped (introduced by the QA-13 fix).

### Verification
- `flutter analyze lib test`: no issues.
- `flutter test`: 111 passed.
- Release build of the dev flavor on an Android 15 emulator: Home, a job's details and Profile rendered with no Flutter errors in logcat.

### Not verified
- Applying, saving profile edits, sign-up, password reset, uploads and notifications were not run against the server.
- Offline behaviour was tested only in widget tests.
- Nothing was run on iOS.
- QA-19 (empty certificate list), QA-30 (on a real sign-in) and QA-61 (on screen) were not tried on the emulator. Whether the server accepts an empty certificate list is unconfirmed.
- QA-55, QA-56, QA-69, QA-70, QA-74, QA-75 and QA-76 have no dedicated test.
