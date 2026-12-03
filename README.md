# Library Management

A starter library catalog with a Flutter Android app, a Java Spring Boot REST
API, and PostgreSQL storage managed through pgAdmin.

## Requirements

- Flutter SDK and Android Studio/Android SDK
- Java 25 (LTS)
- Maven 3.9+
- PostgreSQL (pgAdmin is the database administration interface)

## Create the database

1. Open pgAdmin and connect to your local PostgreSQL server.
2. Create a database named `library_db`.
3. If your local PostgreSQL credentials are not `postgres` / `postgres`, set
   `DB_USER` and `DB_PASSWORD` in the shell before starting the backend.

Spring Boot creates the `books` table on startup. The connection defaults can
also be changed with `DB_URL`, `DB_USER`, and `DB_PASSWORD`.

## Run the backend

From the repository root, in PowerShell:

```powershell
cd library_backend
mvn spring-boot:run
```

The API is available at `http://localhost:8080/api/books`.

## Run the Android app

Start an Android emulator, then from the repository root:

```powershell
cd library_mobile
flutter pub get
flutter run
```

The app's default API address (`10.0.2.2`) routes from the Android emulator to
the host machine. For a physical device, pass the host computer's LAN address:

```powershell
flutter run --dart-define=API_BASE_URL=http://192.168.1.10:8080/api
```

## Book API

| Method | Path | Purpose |
| --- | --- | --- |
| `GET` | `/api/books` | List books |
| `POST` | `/api/books` | Add a book |
| `PUT` | `/api/books/{id}` | Update a book |
| `DELETE` | `/api/books/{id}` | Remove a book |

Book JSON fields: `title`, `author`, `category`, `isbn` (optional), and
`copies` (zero or more).
