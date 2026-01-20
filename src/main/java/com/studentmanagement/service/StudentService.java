package com.studentmanagement.service;

import com.studentmanagement.model.Student;
import com.studentmanagement.repository.StudentRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class StudentService {
    
    @Autowired
    private StudentRepository studentRepository;
    
    public List<Student> getAllStudents() {
        return studentRepository.findAll();
    }
    
    public Optional<Student> getStudentById(Long id) {
        return studentRepository.findById(id);
    }
    
    public Optional<Student> getStudentByStudentId(String studentId) {
        return studentRepository.findByStudentId(studentId);
    }
    
    public Student createStudent(Student student) {
        // Validate student ID uniqueness
        if (studentRepository.existsByStudentId(student.getStudentId())) {
            throw new RuntimeException("Student with ID " + student.getStudentId() + " already exists");
        }
        
        // Validate marks if provided
        validateMarks(student.getMathMarks(), "Math");
        validateMarks(student.getScienceMarks(), "Science");
        validateMarks(student.getEnglishMarks(), "English");
        
        try {
            return studentRepository.save(student);
        } catch (Exception e) {
            throw new RuntimeException("Failed to save student: " + e.getMessage(), e);
        }
    }
    
    private void validateMarks(Double marks, String subject) {
        if (marks != null && (marks < 0 || marks > 100)) {
            throw new RuntimeException(subject + " marks must be between 0 and 100");
        }
    }
    
    public Student updateStudent(Long id, Student studentDetails) {
        Student student = studentRepository.findById(id)
            .orElseThrow(() -> new RuntimeException("Student not found with id: " + id));
        
        // Check if studentId is being changed and if new one already exists
        if (!student.getStudentId().equals(studentDetails.getStudentId()) && 
            studentRepository.existsByStudentId(studentDetails.getStudentId())) {
            throw new RuntimeException("Student with ID " + studentDetails.getStudentId() + " already exists");
        }
        
        student.setStudentId(studentDetails.getStudentId());
        student.setName(studentDetails.getName());
        student.setDateOfBirth(studentDetails.getDateOfBirth());
        student.setBloodGroup(studentDetails.getBloodGroup());
        student.setSection(studentDetails.getSection());
        student.setJoinDate(studentDetails.getJoinDate());
        student.setMathMarks(studentDetails.getMathMarks());
        student.setScienceMarks(studentDetails.getScienceMarks());
        student.setEnglishMarks(studentDetails.getEnglishMarks());
        
        return studentRepository.save(student);
    }
    
    public void deleteStudent(Long id) {
        Student student = studentRepository.findById(id)
            .orElseThrow(() -> new RuntimeException("Student not found with id: " + id));
        studentRepository.delete(student);
    }
}

