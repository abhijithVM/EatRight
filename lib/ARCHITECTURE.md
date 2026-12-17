# Project structure

The app is organized by feature. Each feature keeps its data, domain, and presentation code together.

```text
lib/
├── app.dart
├── main.dart
├── core/
│   ├── error/
│   │   ├── exceptions.dart
│   │   └── failures.dart
│   ├── network/
│   │   └── api_client.dart
│   ├── theme/
│   └── widgets/
│       ├── app_text_form_field.dart
│       ├── app_dropdown_form_field.dart
│       └── app_primary_button.dart
└── features/
    ├── profile/
    │   ├── data/
    │   │   ├── datasources/
    │   │   ├── models/
    │   │   └── repositories/
    │   ├── domain/
    │   │   ├── entities/
    │   │   ├── repositories/
    │   │   └── usecases/
    │   └── presentation/
    │       ├── pages/
    │       └── widgets/
    └── diet_suggestions/
        ├── data/
        │   ├── datasources/
        │   ├── models/
        │   └── repositories/
        ├── domain/
        │   ├── entities/
        │   ├── repositories/
        │   └── usecases/
        └── presentation/
            ├── pages/
            └── widgets/
```

## Layer responsibilities

- **Presentation** contains screens and UI widgets. Add your chosen state-management code here later.
- **Domain** contains app concepts (entities), repository contracts, and use cases. It should not depend on Flutter widgets or data-source implementations.
- **Data** implements the domain repository contracts. Models translate between API/storage formats and domain entities; data sources perform API or local-storage operations.
- **Core** holds code shared across features, such as theme, networking, common errors, and reusable UI controls. Shared controls with the same look and behavior belong in `core/widgets/`; feature-only widgets belong under that feature’s `presentation/widgets/`.

Typical request flow:

```text
Screen → state/controller → use case → domain repository contract
       → repository implementation → data source → API or local storage
```

The data/domain files added for the profile and diet-suggestions features are intentionally empty scaffolds. The current screens still use local widget state and sample food suggestions; no API, repository, use case, or AI behavior is connected yet.
