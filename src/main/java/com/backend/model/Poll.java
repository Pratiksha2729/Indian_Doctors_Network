package com.backend.model;

public class Poll {

    private int id;          // Poll ID
    private String question; // Poll question
    private String options;  // Poll options (you can use a String, or split into a list if needed)

    // Default constructor
    public Poll() {}

    // Parameterized constructor
    public Poll(int id, String question, String options) {
        this.id = id;
        this.question = question;
        this.options = options;
    }

    // Getter and Setter methods for id
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    // Getter and Setter methods for question
    public String getQuestion() {
        return question;
    }

    public void setQuestion(String question) {
        this.question = question;
    }

    // Getter and Setter methods for options
    public String getOptions() {
        return options;
    }

    public void setOptions(String options) {
        this.options = options;
    }

    // You can add other methods like toString() or validate() as needed
}
