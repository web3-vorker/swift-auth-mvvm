# AuthModule (Swift Console)

A small учебный модуль авторизации на Swift с консольным интерфейсом. Проект показывает простую архитектуру с разделением на Models, Storage, Service, ViewModel и View.

## How It Works
- Register creates a new user in memory.
- Login checks email and password.
- Logout clears the current session state.

## Run
1. Open the project in your Swift environment.
2. Build and run the app.
3. Use the console menu to register, log in, and log out.

## Project Structure
- `Models/` data models and state
- `Storage/` in-memory persistence
- `Service/` business logic and validation
- `ViewModels/` connects UI with business logic
- `View/` console UI
- `main.swift` app entry point

## Notes
- Storage is in-memory and resets on every run.
- `test.swift` contains a full copy of the code for study purposes and should be excluded from the build.
