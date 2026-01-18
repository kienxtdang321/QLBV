# Hospital Management System

A comprehensive hospital management system built with Spring Boot and MySQL.

## Features

### Admin Features
- Manage patients (Create, Read, Update, Delete)
- Manage doctors and their schedules
- Manage hospital departments
- View and manage all appointments
- Update appointment status

### Patient Features
- User registration and login
- View and update personal profile
- Browse doctors by department and specialization
- Book medical appointments
- View appointment history
- Cancel appointments

## Technology Stack

- **Backend**: Spring Boot 3.2.1
- **Database**: MySQL 8.0
- **Security**: Spring Security with JWT authentication
- **ORM**: Spring Data JPA (Hibernate)
- **Build Tool**: Maven

## Prerequisites

- Java 17 or higher
- MySQL 8.0 or higher
- Maven 3.6 or higher

## Setup Instructions

### 1. Database Setup

Make sure MySQL is running on your system. The application will automatically create the database `hospital_db` if it doesn't exist.

Default database configuration (can be changed in `application.properties`):
- **URL**: `jdbc:mysql://localhost:3306/hospital_db`
- **Username**: `root`
- **Password**: `root`

### 2. Build the Project

```bash
cd hospital-management-system
mvn clean install
```

### 3. Run the Application

```bash
mvn spring-boot:run
```

The application will start on `http://localhost:8080`

## Default Credentials

**Admin Account:**
- Username: `admin`
- Password: `admin123`

## API Endpoints

### Authentication
- `POST /api/auth/login` - User login
- `POST /api/auth/register` - Patient registration

### Patients
- `GET /api/patients` - Get all patients (Admin only)
- `GET /api/patients/{id}` - Get patient by ID
- `GET /api/patients/profile` - Get current patient profile
- `POST /api/patients` - Create patient (Admin only)
- `PUT /api/patients/{id}` - Update patient
- `DELETE /api/patients/{id}` - Delete patient (Admin only)

### Doctors
- `GET /api/doctors` - Get all doctors
- `GET /api/doctors/{id}` - Get doctor by ID
- `GET /api/doctors/department/{deptId}` - Get doctors by department
- `GET /api/doctors/search?specialization={spec}` - Search doctors
- `POST /api/doctors` - Create doctor (Admin only)
- `PUT /api/doctors/{id}` - Update doctor (Admin only)
- `DELETE /api/doctors/{id}` - Delete doctor (Admin only)

### Departments
- `GET /api/departments` - Get all departments
- `GET /api/departments/{id}` - Get department by ID
- `POST /api/departments` - Create department (Admin only)
- `PUT /api/departments/{id}` - Update department (Admin only)
- `DELETE /api/departments/{id}` - Delete department (Admin only)

### Appointments
- `GET /api/appointments` - Get all appointments (Admin only)
- `GET /api/appointments/{id}` - Get appointment by ID
- `GET /api/appointments/my-appointments` - Get current patient's appointments
- `GET /api/appointments/doctor/{doctorId}` - Get appointments by doctor (Admin only)
- `GET /api/appointments/date/{date}` - Get appointments by date (Admin only)
- `POST /api/appointments` - Book appointment
- `PUT /api/appointments/{id}` - Update appointment
- `PUT /api/appointments/{id}/status` - Update appointment status (Admin only)
- `DELETE /api/appointments/{id}` - Cancel appointment

## Authentication

The API uses JWT (JSON Web Token) for authentication. After logging in, include the token in the Authorization header:

```
Authorization: Bearer <your-jwt-token>
```

## Sample Data

The application comes with pre-loaded sample data:
- 5 departments (Nội, Ngoại, Nhi, Sản, Tim Mạch)
- 7 sample doctors across different departments
- 1 admin account

## Project Structure

```
src/main/java/com/hospital/management/
├── config/              # Configuration classes
├── controller/          # REST controllers
├── dto/                 # Data Transfer Objects
├── entity/              # JPA entities
├── repository/          # JPA repositories
├── security/            # Security components
├── service/             # Business logic
└── HospitalManagementApplication.java
```

## License

This project is open source and available for educational purposes.
