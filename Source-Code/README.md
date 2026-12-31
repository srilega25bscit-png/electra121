# Electra — Your Vote, Your Voice

## 1. Application Name
**Electra** (*Tagline: "Your Vote, Your Voice"*)

---

## 2. Application ID
```text
com.electra.app
```
*(Defined in `android/app/build.gradle.kts`. Version: `1.0.0+2`)*

---

## 3. Application Features

Electra is a cross-platform Flutter voter awareness, registration, and civic engagement application built with a modern **blue-and-white Material 3** theme, responsive layouts, and full **English & Tamil** multilingual support.

- **Splash & Onboarding**: Animated Electra logo (`Your Vote, Your Voice`) and 4-slide voter awareness onboarding.
- **Authentication**: Secure registration, login, email verification, password reset, and logout.
- **Home Dashboard**: Quick-access cards, voter services, important updates, and responsive bottom navigation.
- **User Profile**: Editable personal info, avatar selector, notification/email preferences, and account settings.
- **Voter Tools**: Eligibility checklist, Registration Guide (Form 6), Voter ID (EPIC & Form 8), Required Documents with downloadable checklist, Election Information, Voting Process guide, and Polling Station Search.
- **Engagement**: Notifications & preferences, Global Search, English & Tamil multilingual support, Categorized FAQs, Educational Awareness articles, Interactive Quizzes, and Bookmarks.
- **Admin & Data**: Admin Login & Content Manager, SQLite `DatabaseService`, `DataRepository`, and REST `ApiClient` backend abstraction.
- **Testing**: Unit tests for services and widget tests for eligibility and search screens.

---

## 4. End Users

- **First-Time & Youth Voters (18+)** learning eligibility, documents, and registration.
- **Registered Citizens** managing Voter ID updates, finding polling booths, and reviewing polling-day steps.
- **English & Tamil Speaking Voters** using the built-in language switcher.
- **Students & Civic Learners** exploring articles and quizzes.
- **Administrators** publishing facts, articles, announcements, and voter updates.

---

## 5. Technical Flow

```mermaid
flowchart TD
    A["App Launch (main.dart)"] --> B["SplashScreen"]
    B --> C["OnboardingScreen"]
    C --> D["LoginScreen"]
    D -->|"New User"| E["RegisterScreen"] --> F["EmailVerificationScreen"] --> H["MainShell"]
    D -->|"Forgot Password"| G["ForgotPasswordScreen"]
    D -->|"Verified"| H

    H --> J["Home Dashboard"]
    H --> K["Voter Services & Guides"]
    H --> L["Notifications & Global Search"]
    H --> M["Profile & Language Switcher (EN/TA)"]

    J --> O["Eligibility • Voter ID • Voting Process • Elections"]
    K --> P["Registration Guide • Documents • Polling Station"]
    L --> Q["FAQs • Awareness • Quiz • Bookmarks"]
    M --> R["Admin Login & Content Manager"]

    subgraph DataLayer["Data & Backend Layer"]
        Z1["SharedPreferences"]
        Z2["SQLite DatabaseService & DataRepository"]
        Z3["BackendService & REST ApiClient"]
    end

    D --> Z1
    R --> Z2
    Z2 --> Z3
```

---

## Release Build (Signed Android APK)

1. Configure `android/key.properties` with your keystore credentials.
2. Run:
   ```bash
   flutter build apk --release
   ```
3. The signed release APK will be generated at `build/app/outputs/flutter-apk/app-release.apk`.
