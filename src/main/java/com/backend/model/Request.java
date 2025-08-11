package com.backend.model;

public class Request {
    private int id;
    private String description;
    private String status;
    private String userEmail;

    // Constructor
    public Request(int id, String description, String status, String userEmail) {
        this.id = id;
        this.description = description;
        this.status = status;
        this.userEmail = userEmail;
    }

    // Getters
    public int getId() {
        return id;
    }

    public String getDescription() {
        return description;
    }

    public String getStatus() {
        return status;
    }

    public String getUserEmail() {
        return userEmail;
    }
}
