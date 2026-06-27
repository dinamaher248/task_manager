# Task Manager App

## Overview
Task Manager App is a robust, feature-rich Flutter application designed to help users organize their projects and tasks efficiently. It provides an intuitive interface for managing daily activities, collaborating on projects, and tracking task completion.

## Features
* **Authentication (Login / Register)**: Secure entry points into the app.
* **Session Persistence**: Keeps users logged in across sessions.
* **Projects List**: View all available projects.
* **Project Details**: Dive deep into specific project information.
* **Tasks Management**: View and manage tasks within a project.
* **Add Task**: Create new tasks for a project.
* **Mark Task as Done**: Toggle the completion status of tasks.
* **Profile Screen**: View current user details.
* **Logout**: Securely end the current session.
* **Error Handling**: Comprehensive error management and user feedback.
* **Pull To Refresh**: Refresh project and task lists dynamically.
* **Local Storage**: Caching and persistence mechanisms.
* **Responsive UI**: Adapts smoothly to different screen sizes.

## Architecture
This project is built using industry best practices and modern architectural patterns to ensure scalability, maintainability, and testability.

* **Clean Architecture**: Separation of concerns into Data, Domain, and Presentation layers.
* **Feature-Based Structure**: Code is organized by features (e.g., auth, projects, tasks) rather than by type.
* **Repository Pattern**: Abstracts data sources, providing a clean API for the domain layer.
* **Dependency Injection**: Utilizes `GetIt` as a service locator for decoupled dependencies.
* **BLoC State Management**: Predictable and reactive state management using `flutter_bloc`.

## Project Structure
```text
lib
|   main.dart
|   
+---core
|   +---api
|   +---config
|   +---constants
|   +---di
|   +---errors
|   +---localization
|   +---routes
|   +---theme
|   +---usecase
|   +---utils
|   \---widgets
\---features
    +---auth
    |   +---data
    |   +---domain
    |   \---presentation
    +---home_
    +---login
    +---profile
    +---projects
    +---register
    +---splash
    \---tasks
        +---data
        +---domain
        \---presentation
```

## Tech Stack
* **Flutter**: UI toolkit for building natively compiled applications.
* **Dart**: Programming language.
* **BLoC**: State management library.
* **Dio**: Powerful HTTP client for Dart.
* **GetIt**: Simple Service Locator for dependency injection.
* **SharedPreferences**: Persistent storage for simple data.
* **GoRouter**: Declarative routing package for Flutter.
* **Flutter ScreenUtil**: Responsive design plugin.

## API
The application relies on the **JSONPlaceholder** mock REST API for demonstration purposes, creatively mapping its generic resources to the Task Manager domain:

* **`/users`**: Used for validating user credentials during login and creating profiles on registration.
* **`/posts`**: Mapped to represent **Projects**.
* **`/posts/{id}/comments`**: Mapped to represent **Tasks** belonging to a specific project.

## Screenshots

### Login
![Login](assets/screanshots/login.png)

### Register
![Register](assets/screanshots/register.png)

### Projects
![Projects](assets/screanshots/projects.png)

### Project Details
![Project Details](assets/screanshots/project_details.png)

### Project Details With Tasks
![Project Details With Tasks](assets/screanshots/project_details_with_tasks.png)

### Profile
![Profile](assets/screanshots/profile.png)

## Installation

Follow these steps to set up the project on your local machine:

1. Clone the repository:
   ```bash
   git clone <repository_url>
   ```
2. Fetch project dependencies:
   ```bash
   flutter pub get
   ```
3. Run the application:
   ```bash
   flutter run
   ```

## Dependencies

| Package | Purpose |
|---------|---------|
| `flutter_bloc` | Core state management solution. |
| `dio` | Handling network requests and interceptors. |
| `get_it` | Dependency injection service locator. |
| `shared_preferences` | Local storage for session and token persistence. |
| `go_router` | Managing app navigation and routing logic. |
| `dartz` | Functional programming (Either types for error handling). |
| `equatable` | Value equality for models and states. |
| `flutter_screenutil` | Making UI responsive across different screen sizes. |

## Important Notes

* **Authentication**: The login and registration flows are currently mock-based as JSONPlaceholder does not provide real auth endpoints.
* **JWT Token**: The session token is generated locally (Base64 encoding) upon a successful mock login/register.
* **API Demonstration**: JSONPlaceholder is strictly used for UI and architecture demonstration. 
* **Data Persistence**: Because the mock API does not save newly created data on the server, newly added tasks or toggled statuses may only persist in the app's local state or reset upon restarting.
* **Implementation Decisions**: The use of a domain-driven Clean Architecture ensures that swapping the mock JSONPlaceholder API with a real backend in the future will only require changes in the Data layer, leaving the Domain and Presentation layers untouched.

## Future Improvements

* Integrate a real backend (e.g., Firebase, Node.js, or Supabase) for authentic data persistence.
* Implement a local SQLite or Hive database for comprehensive offline mode.
* Add Push Notifications for task reminders.
* Support project collaboration and task assignment to other users.

## Author

**Name**: Dina Maher  
**Role**: Flutter Developer