# Student Management System

A full-stack Student Management System built with Spring Boot (Java) backend and React.js frontend, featuring a beautiful modern UI and complete CRUD operations.

## Features

- ✅ **Complete CRUD Operations**: Create, Read, Update, and Delete student records
- 📊 **Student Information Management**: 
  - Student ID (unique)
  - Name
  - Date of Birth
  - Blood Group
  - Section
  - Join Date
- 🎨 **Beautiful Modern UI**: Responsive design with gradient themes
- 💾 **MySQL Database**: Persistent data storage
- 🔄 **RESTful API**: Clean API architecture
- ⚡ **Real-time Updates**: Instant UI updates after operations

## Tech Stack

### Backend
- Java 17
- Spring Boot 3.2.0
- Spring Data JPA
- MySQL Database
- Maven

### Frontend
- React.js 18
- HTML5, CSS3
- JavaScript (ES6+)
- Axios for API calls

## Prerequisites

Before you begin, ensure you have the following installed:
- Java JDK 17 or higher
- Maven 3.6+
- Node.js 14+ and npm
- MySQL Server 8.0+
- IDE (IntelliJ IDEA, Eclipse, or VS Code)

## Setup Instructions

### 1. Database Setup

1. Install and start MySQL Server
2. Create a database (or it will be created automatically):
   ```sql
   CREATE DATABASE student_management;
   ```
3. Update database credentials in `src/main/resources/application.properties`:
   ```properties
   spring.datasource.username=your_username
   spring.datasource.password=your_password
   ```

### 2. Backend Setup

1. Navigate to the project root directory
2. Build the project:
   ```bash
   mvn clean install
   ```
3. Run the Spring Boot application:
   ```bash
   mvn spring-boot:run
   ```
   Or run `StudentManagementSystemApplication.java` from your IDE

4. The backend will start on `http://localhost:8080`

### 3. Frontend Setup

1. Navigate to the frontend directory:
   ```bash
   cd frontend
   ```

2. Install dependencies:
   ```bash
   npm install
   ```

3. Start the development server:
   ```bash
   npm start
   ```

4. The frontend will start on `http://localhost:3000`

## API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/students` | Get all students |
| GET | `/api/students/{id}` | Get student by ID |
| POST | `/api/students` | Create a new student |
| PUT | `/api/students/{id}` | Update a student |
| DELETE | `/api/students/{id}` | Delete a student |

## Project Structure

```
StudentManagementSystem/
├── src/
│   └── main/
│       ├── java/
│       │   └── com/studentmanagement/
│       │       ├── StudentManagementSystemApplication.java
│       │       ├── controller/
│       │       │   └── StudentController.java
│       │       ├── model/
│       │       │   └── Student.java
│       │       ├── repository/
│       │       │   └── StudentRepository.java
│       │       └── service/
│       │           └── StudentService.java
│       └── resources/
│           └── application.properties
├── frontend/
│   ├── public/
│   │   └── index.html
│   └── src/
│       ├── App.js
│       ├── App.css
│       ├── index.js
│       ├── index.css
│       ├── components/
│       │   ├── StudentList.js
│       │   ├── StudentList.css
│       │   ├── StudentForm.js
│       │   └── StudentForm.css
│       └── services/
│           └── api.js
├── pom.xml
└── README.md
```

## Usage

1. Start the MySQL database
2. Start the Spring Boot backend server
3. Start the React frontend development server
4. Open your browser and navigate to `http://localhost:3000`
5. Use the "Add New Student" button to create students
6. Click "Edit" to modify student information
7. Click "Delete" to remove a student

## Features in Detail

### Student Form
- Validates all required fields
- Dropdown for blood group selection
- Date pickers for date of birth and join date
- Real-time error messages

### Student List
- Displays all students in a beautiful table
- Color-coded badges for blood group and section
- Quick edit and delete actions
- Responsive design for mobile devices

## Troubleshooting

### Backend Issues
- **Port 8080 already in use**: Change the port in `application.properties`
- **Database connection error**: Verify MySQL is running and credentials are correct
- **Build errors**: Ensure Java 17+ and Maven are properly installed

### Frontend Issues
- **Port 3000 already in use**: React will prompt to use another port
- **API connection error**: Ensure backend is running on port 8080
- **npm install fails**: Try deleting `node_modules` and `package-lock.json`, then run `npm install` again

## License

This project is open source and available for educational purposes.

## Contributing

Feel free to fork this project and submit pull requests for any improvements!

