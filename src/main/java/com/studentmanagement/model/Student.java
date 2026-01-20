package com.studentmanagement.model;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import java.time.LocalDate;

@Entity
@Table(name = "students")
public class Student {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @NotBlank(message = "Student ID is required")
    @Column(unique = true, nullable = false)
    private String studentId;
    
    @NotBlank(message = "Name is required")
    @Column(nullable = false)
    private String name;
    
    @NotNull(message = "Date of birth is required")
    @Column(nullable = false)
    private LocalDate dateOfBirth;
    
    @NotBlank(message = "Blood group is required")
    @Column(nullable = false)
    private String bloodGroup;
    
    @NotBlank(message = "Section is required")
    @Column(nullable = false)
    private String section;
    
    @NotNull(message = "Join date is required")
    @Column(nullable = false)
    private LocalDate joinDate;
    
    @Column(nullable = true)
    private Double mathMarks;
    
    @Column(nullable = true)
    private Double scienceMarks;
    
    @Column(nullable = true)
    private Double englishMarks;
    
    @Column(nullable = true)
    private Double totalMarks;
    
    @Column(nullable = true)
    private Double percentage;
    
    public Student() {
    }
    
    public Student(String studentId, String name, LocalDate dateOfBirth, 
                   String bloodGroup, String section, LocalDate joinDate,
                   Double mathMarks, Double scienceMarks, Double englishMarks) {
        this.studentId = studentId;
        this.name = name;
        this.dateOfBirth = dateOfBirth;
        this.bloodGroup = bloodGroup;
        this.section = section;
        this.joinDate = joinDate;
        this.mathMarks = mathMarks;
        this.scienceMarks = scienceMarks;
        this.englishMarks = englishMarks;
        calculateMarks();
    }
    
    // Getters and Setters
    public Long getId() {
        return id;
    }
    
    public void setId(Long id) {
        this.id = id;
    }
    
    public String getStudentId() {
        return studentId;
    }
    
    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }
    
    public String getName() {
        return name;
    }
    
    public void setName(String name) {
        this.name = name;
    }
    
    public LocalDate getDateOfBirth() {
        return dateOfBirth;
    }
    
    public void setDateOfBirth(LocalDate dateOfBirth) {
        this.dateOfBirth = dateOfBirth;
    }
    
    public String getBloodGroup() {
        return bloodGroup;
    }
    
    public void setBloodGroup(String bloodGroup) {
        this.bloodGroup = bloodGroup;
    }
    
    public String getSection() {
        return section;
    }
    
    public void setSection(String section) {
        this.section = section;
    }
    
    public LocalDate getJoinDate() {
        return joinDate;
    }
    
    public void setJoinDate(LocalDate joinDate) {
        this.joinDate = joinDate;
    }
    
    public Double getMathMarks() {
        return mathMarks;
    }
    
    public void setMathMarks(Double mathMarks) {
        this.mathMarks = mathMarks;
        calculateMarks();
    }
    
    public Double getScienceMarks() {
        return scienceMarks;
    }
    
    public void setScienceMarks(Double scienceMarks) {
        this.scienceMarks = scienceMarks;
        calculateMarks();
    }
    
    public Double getEnglishMarks() {
        return englishMarks;
    }
    
    public void setEnglishMarks(Double englishMarks) {
        this.englishMarks = englishMarks;
        calculateMarks();
    }
    
    public Double getTotalMarks() {
        return totalMarks;
    }
    
    public void setTotalMarks(Double totalMarks) {
        this.totalMarks = totalMarks;
    }
    
    public Double getPercentage() {
        return percentage;
    }
    
    public void setPercentage(Double percentage) {
        this.percentage = percentage;
    }
    
    private void calculateMarks() {
        double total = 0.0;
        int count = 0;
        
        if (mathMarks != null) {
            total += mathMarks;
            count++;
        }
        if (scienceMarks != null) {
            total += scienceMarks;
            count++;
        }
        if (englishMarks != null) {
            total += englishMarks;
            count++;
        }
        
        this.totalMarks = count > 0 ? total : null;
        this.percentage = count > 0 ? (total / (count * 100)) * 100 : null;
    }
}

