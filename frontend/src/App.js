import React, { useState, useEffect } from 'react';
import './App.css';
import StudentList from './components/StudentList';
import StudentForm from './components/StudentForm';
import { getStudents, createStudent, updateStudent, deleteStudent } from './services/api';

function App() {
  const [students, setStudents] = useState([]);
  const [editingStudent, setEditingStudent] = useState(null);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState(null);
  const [showForm, setShowForm] = useState(false);

  useEffect(() => {
    fetchStudents();
  }, []);

  const fetchStudents = async () => {
    setLoading(true);
    setError(null);
    try {
      const data = await getStudents();
      setStudents(data);
    } catch (err) {
      if (err.code === 'ECONNREFUSED' || err.message.includes('Network Error')) {
        setError('❌ Network Error: Backend is not running! Please start the backend server (RUN.bat) and make sure it\'s running on http://localhost:8080');
      } else {
        setError('Failed to fetch students. Please check if the backend is running.');
      }
      console.error('Error fetching students:', err);
    } finally {
      setLoading(false);
    }
  };

  const handleCreate = async (studentData) => {
    try {
      console.log('Creating student with data:', studentData);
      const newStudent = await createStudent(studentData);
      setStudents([...students, newStudent]);
      setShowForm(false);
      setError(null);
    } catch (err) {
      console.error('Error creating student:', err);
      console.error('Error response:', err.response);
      
      let errorMessage = 'Failed to create student';
      if (err.response?.data) {
        if (typeof err.response.data === 'string') {
          errorMessage = err.response.data;
        } else if (err.response.data.error) {
          errorMessage = err.response.data.error;
        } else if (err.response.data.message) {
          errorMessage = err.response.data.message;
        } else {
          errorMessage = JSON.stringify(err.response.data);
        }
      } else if (err.message) {
        errorMessage = err.message;
      }
      
      setError(errorMessage);
      throw err;
    }
  };

  const handleUpdate = async (id, studentData) => {
    try {
      const updatedStudent = await updateStudent(id, studentData);
      setStudents(students.map(s => s.id === id ? updatedStudent : s));
      setEditingStudent(null);
      setShowForm(false);
      setError(null);
    } catch (err) {
      setError(err.response?.data || 'Failed to update student');
      throw err;
    }
  };

  const handleDelete = async (id) => {
    if (window.confirm('Are you sure you want to delete this student?')) {
      try {
        await deleteStudent(id);
        setStudents(students.filter(s => s.id !== id));
        setError(null);
      } catch (err) {
        setError(err.response?.data || 'Failed to delete student');
      }
    }
  };

  const handleEdit = (student) => {
    setEditingStudent(student);
    setShowForm(true);
  };

  const handleCancel = () => {
    setEditingStudent(null);
    setShowForm(false);
  };

  return (
    <div className="app">
      <header className="app-header">
        <h1>🎓 Student Management System</h1>
        <p>Manage student information efficiently</p>
      </header>

      {error && (
        <div className="error-message">
          {error}
          <button onClick={() => setError(null)} className="close-btn">×</button>
        </div>
      )}

      <div className="app-content">
        <div className="toolbar">
          <button 
            className="btn btn-primary" 
            onClick={() => {
              setEditingStudent(null);
              setShowForm(true);
            }}
            disabled={showForm}
          >
            + Add New Student
          </button>
          <button 
            className="btn btn-secondary" 
            onClick={fetchStudents}
            disabled={loading}
          >
            🔄 Refresh
          </button>
        </div>

        {showForm && (
          <StudentForm
            student={editingStudent}
            onSubmit={editingStudent ? 
              (data) => handleUpdate(editingStudent.id, data) : 
              handleCreate
            }
            onCancel={handleCancel}
          />
        )}

        {loading ? (
          <div className="loading">Loading students...</div>
        ) : (
          <StudentList
            students={students}
            onEdit={handleEdit}
            onDelete={handleDelete}
          />
        )}
      </div>
    </div>
  );
}

export default App;

