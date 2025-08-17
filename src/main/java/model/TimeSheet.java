package model;

/**
 * Represents a single timesheet entry, now linked to a user.
 */
public class TimeSheet {
    private String username; // NEW: To link the entry to a user.
    private String date;
    private String task;
    private int hours;

    // Updated constructor to include the username
    public TimeSheet(String username, String date, String task, int hours) {
        this.username = username;
        this.date = date;
        this.task = task;
        this.hours = hours;
    }

    // --- Getters and Setters ---
    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getDate() {
        return date;
    }

    public void setDate(String date) {
        this.date = date;
    }

    public String getTask() {
        return task;
    }

    public void setTask(String task) {
        this.task = task;
    }

    public int getHours() {
        return hours;
    }

    public void setHours(int hours) {
        this.hours = hours;
    }
}
