# Workout Planner

Workout Planner is a Java web application for managing gym workouts.

It allows trainers to:
- register students,
- create and manage exercises,
- assign workout plans to students.

Students can log in and view their assigned workout plans and exercise details.

## Tech Stack

- Java 17
- Servlet/JSP (Jakarta/Javax Servlet API)
- JPA + Hibernate
- MySQL
- Maven
- Tomcat 9

## Project Structure

- `workout-planner-web/src/main/java/model` - domain entities
- `workout-planner-web/src/main/java/repository` - query/repository classes
- `workout-planner-web/src/main/java/dao` - generic DAO and JPA utility
- `workout-planner-web/src/main/java/servlet` - HTTP controllers
- `workout-planner-web/src/main/webapp` - JSP pages and static assets

## Prerequisites

- JDK 17 installed
- Maven installed and available in PATH
- MySQL running locally
- Apache Tomcat 9

## Database Configuration

Update database credentials in:

- `workout-planner-web/src/main/resources/META-INF/persistence.xml`

Default persistence unit name is `pu`.

## Build

From the project root:

```bash
cd workout-planner-web
mvn clean package
```

This generates a WAR file in `workout-planner-web/target`.

## Run

Deploy the generated WAR to Tomcat and open:

- `http://localhost:8080/workout-planner-web/login.jsp`

## Notes

- Login is split by profile: student (`registrationNumber`) and trainer (`CBO`).
- Session handling is currently implemented with an in-memory static helper (`LoggedInUser`).
