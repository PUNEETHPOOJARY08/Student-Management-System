import React, { useState, useEffect } from 'react';
import './StudentForm.css';

const StudentForm = ({ student, onSubmit, onCancel }) => {
  const [formData, setFormData] = useState({
    studentId: '',
    name: '',
    dateOfBirth: '',
    bloodGroup: '',
    section: '',
    joinDate: '',
    mathMarks: '',
    scienceMarks: '',
    englishMarks: ''
  });
  
  const [errors, setErrors] = useState({});
  const [submitting, setSubmitting] = useState(false);

  useEffect(() => {
    if (student) {
      setFormData({
        studentId: student.studentId || '',
        name: student.name || '',
        dateOfBirth: student.dateOfBirth || '',
        bloodGroup: student.bloodGroup || '',
        section: student.section || '',
        joinDate: student.joinDate || '',
        mathMarks: student.mathMarks !== null && student.mathMarks !== undefined ? student.mathMarks : '',
        scienceMarks: student.scienceMarks !== null && student.scienceMarks !== undefined ? student.scienceMarks : '',
        englishMarks: student.englishMarks !== null && student.englishMarks !== undefined ? student.englishMarks : ''
      });
    }
  }, [student]);

  const validate = () => {
    const newErrors = {};
    
    if (!formData.studentId.trim()) {
      newErrors.studentId = 'Student ID is required';
    }
    
    if (!formData.name.trim()) {
      newErrors.name = 'Name is required';
    }
    
    if (!formData.dateOfBirth) {
      newErrors.dateOfBirth = 'Date of birth is required';
    }
    
    if (!formData.bloodGroup.trim()) {
      newErrors.bloodGroup = 'Blood group is required';
    }
    
    if (!formData.section.trim()) {
      newErrors.section = 'Section is required';
    }
    
    if (!formData.joinDate) {
      newErrors.joinDate = 'Join date is required';
    }
    
    // Validate marks if provided
    if (formData.mathMarks !== '' && formData.mathMarks !== null) {
      const marks = parseFloat(formData.mathMarks);
      if (isNaN(marks) || marks < 0 || marks > 100) {
        newErrors.mathMarks = 'Math marks must be between 0 and 100';
      }
    }
    
    if (formData.scienceMarks !== '' && formData.scienceMarks !== null) {
      const marks = parseFloat(formData.scienceMarks);
      if (isNaN(marks) || marks < 0 || marks > 100) {
        newErrors.scienceMarks = 'Science marks must be between 0 and 100';
      }
    }
    
    if (formData.englishMarks !== '' && formData.englishMarks !== null) {
      const marks = parseFloat(formData.englishMarks);
      if (isNaN(marks) || marks < 0 || marks > 100) {
        newErrors.englishMarks = 'English marks must be between 0 and 100';
      }
    }
    
    setErrors(newErrors);
    return Object.keys(newErrors).length === 0;
  };

  const handleChange = (e) => {
    const { name, value } = e.target;
    setFormData(prev => ({
      ...prev,
      [name]: value
    }));
    
    // Clear error when user starts typing
    if (errors[name]) {
      setErrors(prev => ({
        ...prev,
        [name]: ''
      }));
    }
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    
    if (!validate()) {
      return;
    }
    
    setSubmitting(true);
    try {
      // Convert marks to numbers or null
      const submitData = {
        ...formData,
        mathMarks: formData.mathMarks === '' ? null : parseFloat(formData.mathMarks),
        scienceMarks: formData.scienceMarks === '' ? null : parseFloat(formData.scienceMarks),
        englishMarks: formData.englishMarks === '' ? null : parseFloat(formData.englishMarks)
      };
      await onSubmit(submitData);
    } catch (err) {
      // Error handling is done in parent component
    } finally {
      setSubmitting(false);
    }
  };

  return (
    <div className="student-form-container">
      <div className="form-header">
        <h2>{student ? '✏️ Edit Student' : '➕ Add New Student'}</h2>
      </div>
      
      <form onSubmit={handleSubmit} className="student-form">
        <div className="form-row">
          <div className="form-group">
            <label htmlFor="studentId">
              Student ID <span className="required">*</span>
            </label>
            <input
              type="text"
              id="studentId"
              name="studentId"
              value={formData.studentId}
              onChange={handleChange}
              className={errors.studentId ? 'error' : ''}
              placeholder="Enter student ID"
            />
            {errors.studentId && <span className="error-message">{errors.studentId}</span>}
          </div>

          <div className="form-group">
            <label htmlFor="name">
              Name <span className="required">*</span>
            </label>
            <input
              type="text"
              id="name"
              name="name"
              value={formData.name}
              onChange={handleChange}
              className={errors.name ? 'error' : ''}
              placeholder="Enter full name"
            />
            {errors.name && <span className="error-message">{errors.name}</span>}
          </div>
        </div>

        <div className="form-row">
          <div className="form-group">
            <label htmlFor="dateOfBirth">
              Date of Birth <span className="required">*</span>
            </label>
            <input
              type="date"
              id="dateOfBirth"
              name="dateOfBirth"
              value={formData.dateOfBirth}
              onChange={handleChange}
              className={errors.dateOfBirth ? 'error' : ''}
              max={new Date().toISOString().split('T')[0]}
            />
            {errors.dateOfBirth && <span className="error-message">{errors.dateOfBirth}</span>}
          </div>

          <div className="form-group">
            <label htmlFor="bloodGroup">
              Blood Group <span className="required">*</span>
            </label>
            <select
              id="bloodGroup"
              name="bloodGroup"
              value={formData.bloodGroup}
              onChange={handleChange}
              className={errors.bloodGroup ? 'error' : ''}
            >
              <option value="">Select blood group</option>
              <option value="A+">A+</option>
              <option value="A-">A-</option>
              <option value="B+">B+</option>
              <option value="B-">B-</option>
              <option value="AB+">AB+</option>
              <option value="AB-">AB-</option>
              <option value="O+">O+</option>
              <option value="O-">O-</option>
            </select>
            {errors.bloodGroup && <span className="error-message">{errors.bloodGroup}</span>}
          </div>
        </div>

        <div className="form-row">
          <div className="form-group">
            <label htmlFor="section">
              Section <span className="required">*</span>
            </label>
            <input
              type="text"
              id="section"
              name="section"
              value={formData.section}
              onChange={handleChange}
              className={errors.section ? 'error' : ''}
              placeholder="e.g., A, B, C"
            />
            {errors.section && <span className="error-message">{errors.section}</span>}
          </div>

          <div className="form-group">
            <label htmlFor="joinDate">
              Join Date <span className="required">*</span>
            </label>
            <input
              type="date"
              id="joinDate"
              name="joinDate"
              value={formData.joinDate}
              onChange={handleChange}
              className={errors.joinDate ? 'error' : ''}
              max={new Date().toISOString().split('T')[0]}
            />
            {errors.joinDate && <span className="error-message">{errors.joinDate}</span>}
          </div>
        </div>

        <div className="marks-section">
          <h3 className="marks-header">📊 Marks (Optional)</h3>
          <div className="form-row">
            <div className="form-group">
              <label htmlFor="mathMarks">
                Math Marks
              </label>
              <input
                type="number"
                id="mathMarks"
                name="mathMarks"
                value={formData.mathMarks}
                onChange={handleChange}
                className={errors.mathMarks ? 'error' : ''}
                placeholder="0-100"
                min="0"
                max="100"
                step="0.01"
              />
              {errors.mathMarks && <span className="error-message">{errors.mathMarks}</span>}
            </div>

            <div className="form-group">
              <label htmlFor="scienceMarks">
                Science Marks
              </label>
              <input
                type="number"
                id="scienceMarks"
                name="scienceMarks"
                value={formData.scienceMarks}
                onChange={handleChange}
                className={errors.scienceMarks ? 'error' : ''}
                placeholder="0-100"
                min="0"
                max="100"
                step="0.01"
              />
              {errors.scienceMarks && <span className="error-message">{errors.scienceMarks}</span>}
            </div>

            <div className="form-group">
              <label htmlFor="englishMarks">
                English Marks
              </label>
              <input
                type="number"
                id="englishMarks"
                name="englishMarks"
                value={formData.englishMarks}
                onChange={handleChange}
                className={errors.englishMarks ? 'error' : ''}
                placeholder="0-100"
                min="0"
                max="100"
                step="0.01"
              />
              {errors.englishMarks && <span className="error-message">{errors.englishMarks}</span>}
            </div>
          </div>
        </div>

        <div className="form-actions">
          <button
            type="button"
            className="btn btn-secondary"
            onClick={onCancel}
            disabled={submitting}
          >
            Cancel
          </button>
          <button
            type="submit"
            className="btn btn-success"
            disabled={submitting}
          >
            {submitting ? 'Saving...' : (student ? 'Update Student' : 'Add Student')}
          </button>
        </div>
      </form>
    </div>
  );
};

export default StudentForm;

