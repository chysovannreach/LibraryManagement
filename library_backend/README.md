# library_backend

Java 21 / Spring Boot REST API starter for the Library Management System.

## Requirements
- JDK 21
- IntelliJ IDEA
- Internet access to Maven Central for first-time dependency downloads

## Open and run
1. Open this folder in IntelliJ IDEA.
2. Allow IntelliJ to load the Maven project.
3. Ensure Maven offline mode is disabled.
4. Run `LibraryBackendApplication`.
5. Open `http://localhost:8080/api/health` to check the starter endpoint.

## Database
No database is selected or configured yet. PostgreSQL, MySQL, or another supported database can be added after you choose one.

## Maven troubleshooting
- The first build requires access to `https://repo.maven.apache.org/maven2/`.
- If artifact transfers fail, inspect the full Maven error (DNS, timeout, TLS/certificate, or repository configuration).
- IntelliJ's bundled Maven can be used; the `mvn` command does not need to be available in Windows PATH when running through IntelliJ.
