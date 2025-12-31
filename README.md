# 📱 Task10 — Flutter Test Automation
 
The goal of this repository is to demonstrate practical skills in writing **unit, widget, and integration tests** for a Flutter application, covering UI behavior, validation logic, navigation, and end-to-end user flows.

---

## 🎯 Project Goals

- Demonstrate automated testing skills in Flutter
- Write clean, readable, and maintainable tests
- Cover real-world user scenarios (login, logout, checkout)
- Test asynchronous UI behavior and navigation

---

## 🧰 Technology Stack

- **Flutter / Dart** (`SDK ^3.10.3`)
- **flutter_test** — unit and widget testing
- **faker** — test data generation

---

## 📂 Project Structure
```bash
lib/
├─ main.dart
└─ pages/
├─ home_page.dart
├─ login_page.dart
├─ product_page.dart
├─ checkout_page.dart
├─ counter_page.dart
└─ long_list_page.dart

test/
├─ login_with_valid_credentials_test.dart
├─ login_with_invalid_password_test.dart
├─ login_with_empty_fields_validation_test.dart
├─ logout_test.dart
├─ checkout_flow_test.dart
├─ navigation_buttons_at_home_page_are_visible_test.dart
├─ only_one_logout_button_exists_test.dart
├─ increment_test.dart
├─ tap_test.dart
├─ scroll_until_visible_test.dart
├─ enter_text_field_test.dart
├─ wait_for_test.dart
├─ wait_for_absent_test.dart
├─ delayed_text_doesnt_appear_when_disabled_test.dart
└─ temporary_text_returns_test.dart
```
## 🚀 Running the Tests

### Install dependencies
```bash
flutter pub get
```
### Run unit and widget tests
```bash
flutter test
```