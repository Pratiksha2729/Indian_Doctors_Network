package com.backend.model;

public class User {
    private int id;
    private String fullName;
    private String email;
    private String mobileNumber;
    private String specialistDomain;
    private String college;
    private String location;
    private String password;

    // Getters and setters for all fields
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getMobileNumber() { return mobileNumber; }
    public void setMobileNumber(String mobileNumber) { this.mobileNumber = mobileNumber; }

    public String getSpecialistDomain() { return specialistDomain; }
    public void setSpecialistDomain(String specialistDomain) { this.specialistDomain = specialistDomain; }

    public String getCollege() { return college; }
    public void setCollege(String college) { this.college = college; }

    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
}
