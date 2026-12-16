# AGENTS.md — San3a Flutter Project

## 1. Project Overview

San3a is an existing Flutter application.

Your role is to continue developing the existing project based on:
- The connected Figma design.
- The existing Flutter codebase.
- The existing Mock Backend.
- The current project architecture and dependencies.

Do not treat this as a brand-new project. Inspect existing code before implementing anything.

## 2. Mandatory Rules

- Read and understand existing files before changing them.
- Preserve existing functionality.
- Do not delete, overwrite, or replace existing implementations without approval.
- Do not invent screens, fields, API endpoints, or business rules.
- Do not introduce unnecessary dependencies.
- Avoid duplicated code and duplicated widgets.
- Use reusable, maintainable, and readable code.
- Keep implementation consistent with the existing project conventions.
- Do not modify `mock_backend/db.json` or its configuration unless explicitly requested.
- Never commit `.env` or real credentials.
- Ask for clarification when an important requirement is unclear.

## 3. Figma Design Rules

The connected Figma file contains the complete current design.

Before implementing a screen:
1. Inspect its current Figma design.
2. Identify its components and interactions.
3. Check its relationship with other screens.
4. Identify reusable components and design tokens.

Implementation rules:
- Follow the current Figma design as closely as possible.
- Implement only screens that currently exist and belong to active user flows.
- If a screen has been removed from the current design, do not implement it.
- Do not recreate removed screens from assumptions or outdated references.
- Preserve colors, typography, spacing, border radius, icons, and component proportions.
- Use shared widgets for repeated UI components.
- Do not substitute custom assets with random icons or images.
- Use existing assets whenever available.
- Report missing assets instead of silently replacing them.

## 4. Architecture and Code Organization

The project already has an existing Feature-Based Architecture.

Inspect the existing structure before proposing or changing it.

Use the following architectural direction for new features, adapting it to existing conventions:

feature_name/
- data/
  - data_sources/
  - models/
  - repositories/
- domain/
  - entities/
  - repositories/
  - use_cases/
- presentation/
  - cubit/
  - screens/
  - widgets/

Shared project functionality belongs in `core/`, such as:
- Network configuration.
- Dependency injection.
- Routing.
- Theme and design system.
- Shared constants.
- Error handling.
- Reusable widgets.

Do not reorganize existing features just to match this example.

## 5. State Management

- Use the existing `flutter_bloc` and Cubit approach.
- Keep business logic outside UI widgets.
- Keep Cubits focused on their respective features.
- Define clear states for loading, success, empty, and error cases.
- Do not put API requests directly inside screen widgets.
- Reuse existing Cubits and States when appropriate.

## 6. API and Mock Backend Integration

The project already contains a `mock_backend/` directory.

Inspect these files before integration:
- `mock_backend/db.json`
- `mock_backend/package.json`
- `mock_backend/package-lock.json`

The Mock Backend uses JSON Server.

Existing resources include:
- categories
- workers
- services
- availability
- offers
- bookings
- notifications
- reviews

Important:
- Verify actual endpoint paths, field names, ID types, and relationships directly from the current `db.json`.
- Do not assume the data schema from resource names.
- Do not invent missing endpoints or fields.
- JSON Server provides REST operations, but does not automatically implement all real business validation.
- Report missing business logic or API requirements.
- Do not modify the Mock Backend without explicit approval.

## 7. Networking

Use the existing `dio` dependency.

- Create or reuse a centralized Dio client.
- Keep the base URL in one centralized configuration.
- Do not hardcode API URLs in screens, Cubits, repositories, or data sources.
- Handle loading, errors, and unsuccessful responses properly.
- Keep data sources responsible for remote communication.
- Keep repositories responsible for coordinating data access.

## 8. Environment Variables

Use `flutter_dotenv` for environment configuration.

Files:
- `.env`: local developer configuration; must not be committed.
- `.env.example`: shared template; must be committed.

Expected variable:

API_BASE_URL=

Rules:
- Load `.env` before `runApp()`.
- Read configuration through a centralized