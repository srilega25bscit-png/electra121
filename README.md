# Electra — Your Vote, Your Voice

## 1. Application Name
**Electra** (*Tagline: "Your Vote, Your Voice"*)

---

## 2. Application ID
```text
com.example.rainwater_calculator
```
*(Defined in `greatest/Source-Code/android/app/build.gradle.kts`. Version: `1.0.0+2`)*

---

## 3. Application Features

Electra is a cross-platform Flutter voter awareness, registration, and civic engagement application built with a modern **blue-and-white Material 3** theme, responsive layouts, and full **English & Tamil** multilingual support.

### Core & User Experience
- **Animated Splash Screen**: Branded Electra logo with scale/fade animation and smooth transition.
- **Onboarding Flow**: 4-slide introduction covering voter awareness, registration, eligibility, and app benefits with persistent completion state.
- **Authentication**: Secure registration, login, email verification, password reset, and logout.
- **Home Dashboard**: Hero banner, responsive quick-access cards, voter service tiles, important updates, and bottom navigation.
- **User Profile**: Editable personal details, interactive avatar switcher, notification/email preferences, and account settings.
- **Multilingual Support**: Instant one-tap switching between **English** and **தமிழ் (Tamil)** persisted across sessions.

### Voter Information & Services
- **Voter Eligibility Checker**: Interactive checklist covering age (18+), citizenship, ordinary residency, and valid ID/address proof.
- **Registration Guide**: Step-by-step Form 6 instructions, required documents list, and official portal links.
- **Voter ID (EPIC) Guidance**: Details on Form 6, Form 6A (overseas voters), Form 8 (corrections/transfers), and status-checking links.
- **Required Documents**: Categorized Identity, Age, and Address proofs with examples and a downloadable/copyable checklist.
- **Election Information**: Overview of General, State Assembly, and Local Body elections, democratic principles, voter responsibility, and guidelines.
- **Voting Process Guide**: Illustrated 5-step polling-day walkthrough including EVM and VVPAT verification.
- **Polling Station Search**: Booth search by name, area, or constituency, location permission prompt, accessibility info, and official ECI booth link.

### Engagement, Search & Learning
- **Notifications & Updates**: Filterable announcements, registration reminders, and important updates with preference toggles.
- **Global Search**: Live keyword and category search across registration, eligibility, Voter ID, documents, FAQs, and elections.
- **Categorized FAQs**: Expandable, searchable frequently asked questions.
- **Educational Awareness**: Illustrated democratic awareness articles and responsible voting principles.
- **Interactive Quizzes**: Multiple-choice quizzes across Easy, Medium, and Hard difficulty levels with explanations, scores, and saved progress.
- **Bookmarks**: Save, view, manage, and remove important voter awareness items.

### Administration, Data & Quality
- **Admin Dashboard**: Secure admin login and content manager for publishing/deleting facts, articles, announcements, and voter information.
- **Database & Backend Architecture**: Environment config (`dev`, `staging`, `prod`), REST `ApiClient`, `BackendService` abstraction, SQLite `DatabaseService` (`users`, `profiles`, `bookmarks`, `content`, `app_settings`), and unified `DataRepository`.
- **Testing**: Unit tests for services and widget tests for key interactive screens.

---

## 4. End Users

- **First-Time & Youth Voters (18+)**: Looking to understand eligibility, prepare required documents, and complete Form 6 registration.
- **Registered Citizens**: Checking Voter ID (EPIC) details, applying for Form 8 corrections/transfers, locating polling booths, and following polling-day instructions.
- **English & Tamil Speaking Voters**: Accessing civic information comfortably in their preferred language.
- **Students & Civic Learners**: Testing their knowledge through educational articles and interactive quizzes.
- **Application Administrators**: Managing facts, articles, announcements, and voter updates through the Admin Content Manager.

---

## 5. Technical Flow

```mermaid
flowchart TD
    A["App Launch (main.dart)"] --> B["SplashScreen (Animated Electra Logo)"]
    B --> C["OnboardingScreen (4 Slides)"]
    C --> D["LoginScreen (Authentication)"]
    D -->|"New User"| E["RegisterScreen"]
    E --> F["EmailVerificationScreen"]
    D -->|"Forgot Password"| G["ForgotPasswordScreen"]
    D -->|"Verified User"| H["MainShell (AppBar + Bottom Navigation)"]
    F --> H

    H --> I["Global Search & Language Switcher (EN / TA)"]
    H --> J["Home Dashboard"]
    H --> K["Services & Voter Tools"]
    H --> L["Notifications & Updates"]
    H --> M["Guides & Learning"]
    H --> N["User Profile & Settings"]

    J --> O["Voter Eligibility Checker"]
    J --> P["Voter ID (EPIC) & Form 8"]
    J --> Q["Voting Process Guide"]
    J --> R["Election Information"]

    K --> S["Registration Guide (Form 6)"]
    K --> T["Required Documents Checklist"]
    K --> U["Polling Station Search"]

    M --> V["FAQs & Educational Awareness"]
    M --> W["Interactive Quiz"]
    M --> X["Saved Bookmarks"]

    N --> Y["Admin Login & Content Manager"]

    subgraph DataLayer["Data & Backend Layer"]
        Z1["SharedPreferences (Auth, Language, Prefs, Bookmarks)"]
        Z2["SQLite DatabaseService & DataRepository"]
        Z3["BackendService & REST ApiClient"]
    end

    D --> Z1
    N --> Z1
    W --> Z1
    X --> Z1
    Y --> Z2
    Z2 --> Z3
```

---

## Release Build (Signed Android APK)

1. Configure `greatest/Source-Code/android/key.properties` with your keystore credentials.
2. Run inside `greatest/Source-Code`:
   ```bash
   flutter build apk --release
   ```
3. The signed release APK is generated at `build/app/outputs/flutter-apk/app-release.apk`.
