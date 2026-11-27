# TTB Spark – Test Automation Assignment

Author: Pohnnapa Pookongsang

| No. | Task | Folder | Tool |
| --- | --- | --- | --- |
| 1 | Duplicate items from List A and List B | `01_duplicate_items/` | Python + pytest |
| 2 | Login tests for the-internet.herokuapp.com | `02_web_login/` | Robot Framework + SeleniumLibrary |
| 3 | GET user API tests for reqres.in | `03_api_reqres/` | Robot Framework + RequestsLibrary |
| 4 | Test coverage + automation for Minimal-Todo Android app | `04_mobile_minimal_todo/` | Robot Framework + Appium |
| 5 | Jenkins pipeline | `Jenkinsfile` | Jenkins declarative pipeline |
| 6 | Simple cipher decryption | `06_simple_cipher/` | Python + pytest |

## Setup

```bash
python -m venv .venv
source .venv/bin/activate        # Windows: .venv\Scripts\activate
pip install -r requirements.txt
```
Web tests need Google Chrome (Selenium Manager downloads the driver automatically).

## 1. Duplicate items

```bash
cd 01_duplicate_items
python find_duplicates.py        # Duplicates: [1, 2, 3, 5, 6]
python -m pytest -q
```
Items are kept in the order of List A and added once only. A set is used for List B, so the check is O(n + m).

## 2. Web login tests

```bash
robot --outputdir results/web 02_web_login
robot --outputdir results/web --variable HEADLESS:True 02_web_login     # without opening a browser window
```
Test cases: Login success (then Logout), Login failed - Password incorrect, Login failed - Username not found.
Locators and page keywords are in `02_web_login/resources/login_page.resource`.

## 3. API tests

```bash
robot --outputdir results/api 03_api_reqres
robot --outputdir results/api --variable REQRES_API_KEY:<your_key> 03_api_reqres
```
Test cases: Get user profile success (status 200 + id, email, first name, last name, avatar), Get user profile but user not found (status 404 + body `{}`).
Since 2025 ReqRes can require an `x-api-key` header. The suite sends `reqres-free-v1` by default; if you get `401`, create a free key at https://app.reqres.in and pass it with `--variable`.

## 4. Mobile – Minimal-Todo (Robot Framework + Appium)

Test coverage (21 cases: 12 automated, 9 manual): [`04_mobile_minimal_todo/TEST_CASES.md`](04_mobile_minimal_todo/TEST_CASES.md)

Requirements: Node.js, Appium 2 + UiAutomator2 driver, Android SDK, an emulator or real device.
```bash
npm install -g appium
appium driver install uiautomator2
appium                                   # starts server on http://127.0.0.1:4723
```
Build the APK and put it at `04_mobile_minimal_todo/app/minimal-todo.apk` (see `app/README.md`), then:
```bash
robot --outputdir results/mobile 04_mobile_minimal_todo/tests
robot --outputdir results/mobile -v APP_PATH:/path/to/app.apk -v DEVICE_NAME:emulator-5554 04_mobile_minimal_todo/tests
```
Resource ids come from the app source (`res/layout/*.xml`). Every test starts with a clean app (`noReset=false`), so tests do not depend on each other.

## 5. Jenkins

`Jenkinsfile` has the 3 stages from the assignment: **Checkout Code From Git → Run Test Automate → Send Result To Jenkins**.
- Parameter `SUITE` = all / web / api / mobile / python
- Results are published with the Robot Framework plugin and JUnit, and archived as build artifacts
- Credential `reqres-api-key` (Secret text) is used for the API suite

## 6. Simple cipher

```bash
cd 06_simple_cipher
python simple_cipher.py          # TRYME
python -m pytest -q
```
Each letter moves k steps back on the A-Z wheel: `(index - k) mod 26`, so it wraps from A to Z and works for k > 26.
