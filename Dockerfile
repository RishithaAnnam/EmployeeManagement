# Use OpenJDK base image
FROM openjdk:17-jdk-slim

# Set the working directory inside the container
WORKDIR /app

# Copy the built JAR file into the container
COPY target/Employee-management-system-1-0.0.1-SNAPSHOT.jar app.jar


# Expose the port your Spring Boot app runs on (adjust if needed)
EXPOSE 7777

# Run the application
ENTRYPOINT ["java", "-jar", "app.jar"]

------------------------------------------------------
version: '3.8'

services:
  backend:
    build: "C:/Users/91984/OneDrive/Desktop/Employee-management-system-1/Employee-management-system-1"
    container_name: employee_backend
    ports:
      - "8080:8080"
    depends_on:
      - mysql-db

  frontend:
    build: "C:/Users/91984/OneDrive/Desktop/employee_frontend/employee_frontend"
    container_name: employee_frontend
    ports:
      - "3000:3000"
    depends_on:
      - backend

  mysql-db:  # ✅ Correct indentation (should not be inside frontend)
    image: mysql:latest
    container_name: mysql-db
    restart: always
    environment:
      MYSQL_ROOT_PASSWORD: "Pravallika@09"
      MYSQL_DATABASE: employee_attendance
    ports:
      - "3307:3306"  # Change host port to 3307 to avoid conflicts
what is meant by a docker compose file
=================================================================================


My project is an Employee Management System built with Spring Boot for the backend and React for the frontend.
It allows employees to register, login, and mark daily attendance, while preventing duplicate entries for the same day.

The backend uses Spring Data JPA for database operations with MySQL, follows the MVC architecture, and exposes REST APIs for authentication, employee management, and attendance tracking.

I enabled CORS so the React frontend (port 3000) can communicate with the backend (port 7777), and implemented custom exception handling for errors like duplicate attendance or employee not found.

The system is fully containerized with Docker, allowing the frontend, backend, and database to run in separate containers and communicate seamlessly.

Key improvements could include JWT-based authentication, password hashing, and role-based access control.

Overall, this project demonstrates my understanding of full-stack development, REST APIs, database integration, and containerized deployment.”


=====================================================================================================
“In my Employee Management System project, I used a Docker Compose file to manage multiple containers — my React frontend, Spring Boot backend, and MySQL database.

The Compose file defines how each container should build, what ports they use, and in what order they start.
Using Docker Compose, I can start my entire application stack with one command (docker-compose up) instead of running each container manually.

This makes deployment and environment management much easier and consistent.”

“React is a JavaScript library used to build fast, dynamic, and interactive frontends. In my project, I used React to create the Employee Management System UI that interacts seamlessly with the backend APIs.”
========================================
Easy Explanation:

Spring Data JPA for database operations with MySQL

Instead of writing raw SQL queries, we use Spring Data JPA, which lets us interact with the MySQL database using Java objects.

Example: If we have an Employee entity, we can save, update, or fetch employees from the database using simple Java methods.

Follows MVC architecture

MVC (Model-View-Controller) separates the backend into three layers:

Model: Represents the data (like Employee and Attendance entities)

Controller: Handles incoming requests (like API calls /api/employees)

Service: Contains business logic (like checking duplicate attendance)

This structure keeps the code organized and easy to maintain.

Exposes REST APIs

The backend provides REST endpoints that the frontend can call to perform actions.

Examples of API functions:

Authentication: Register/login employees

Employee management: Add or view employees

Attendance tracking: Mark and view attendance


=================================
note to know normally:Dependency Injection is like giving a class the things it needs, instead of it creating them itself.
