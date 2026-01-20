import React from 'react';
import './StudentList.css';

const StudentList = ({ students, onEdit, onDelete }) => {
  const formatDate = (dateString) => {
    if (!dateString) return 'N/A';
    const date = new Date(dateString);
    return date.toLocaleDateString('en-US', { 
      year: 'numeric', 
      month: 'short', 
      day: 'numeric' 
    });
  };

  if (students.length === 0) {
    return (
      <div className="empty-state">
        <div className="empty-icon">📚</div>
        <h2>No Students Found</h2>
        <p>Add your first student to get started!</p>
      </div>
    );
  }

  return (
    <div className="student-list">
      <h2 className="list-header">Students ({students.length})</h2>
      <div className="table-container">
        <table className="student-table">
          <thead>
            <tr>
              <th>Student ID</th>
              <th>Name</th>
              <th>Date of Birth</th>
              <th>Blood Group</th>
              <th>Section</th>
              <th>Join Date</th>
              <th>Math</th>
              <th>Science</th>
              <th>English</th>
              <th>Total</th>
              <th>Percentage</th>
              <th>Actions</th>
            </tr>
          </thead>
          <tbody>
            {students.map((student) => (
              <tr key={student.id}>
                <td className="student-id">{student.studentId}</td>
                <td className="student-name">{student.name}</td>
                <td>{formatDate(student.dateOfBirth)}</td>
                <td>
                  <span className="blood-group">{student.bloodGroup}</span>
                </td>
                <td>
                  <span className="section-badge">{student.section}</span>
                </td>
                <td>{formatDate(student.joinDate)}</td>
                <td>
                  {student.mathMarks !== null && student.mathMarks !== undefined ? (
                    <span className="marks-value">{student.mathMarks.toFixed(1)}</span>
                  ) : (
                    <span className="marks-na">-</span>
                  )}
                </td>
                <td>
                  {student.scienceMarks !== null && student.scienceMarks !== undefined ? (
                    <span className="marks-value">{student.scienceMarks.toFixed(1)}</span>
                  ) : (
                    <span className="marks-na">-</span>
                  )}
                </td>
                <td>
                  {student.englishMarks !== null && student.englishMarks !== undefined ? (
                    <span className="marks-value">{student.englishMarks.toFixed(1)}</span>
                  ) : (
                    <span className="marks-na">-</span>
                  )}
                </td>
                <td>
                  {student.totalMarks !== null && student.totalMarks !== undefined ? (
                    <span className="total-marks">{student.totalMarks.toFixed(1)}</span>
                  ) : (
                    <span className="marks-na">-</span>
                  )}
                </td>
                <td>
                  {student.percentage !== null && student.percentage !== undefined ? (
                    <span className={`percentage ${student.percentage >= 60 ? 'pass' : 'fail'}`}>
                      {student.percentage.toFixed(1)}%
                    </span>
                  ) : (
                    <span className="marks-na">-</span>
                  )}
                </td>
                <td>
                  <div className="action-buttons">
                    <button
                      className="btn-action btn-edit"
                      onClick={() => onEdit(student)}
                      title="Edit"
                    >
                      ✏️ Edit
                    </button>
                    <button
                      className="btn-action btn-delete"
                      onClick={() => onDelete(student.id)}
                      title="Delete"
                    >
                      🗑️ Delete
                    </button>
                  </div>
                </td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </div>
  );
};

export default StudentList;

