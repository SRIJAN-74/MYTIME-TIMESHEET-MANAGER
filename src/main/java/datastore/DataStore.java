package datastore;

import model.TimeSheet;
import model.User;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/**
 * A simple in-memory data store.
 * In a real application, this would be a database.
 */
public class DataStore {

    // Stores all registered users, with the username as the key.
    public static final Map<String, User> USERS = new ConcurrentHashMap<>();

    // Stores all timesheets, with the username as the key mapping to a list of their entries.
    public static final Map<String, List<TimeSheet>> TIMESHEETS = new ConcurrentHashMap<>();

    // A static initializer block to add a default user for testing.
    static {
        User testUser = new User("testuser", "password123");
        USERS.put(testUser.getUsername(), testUser);
        TIMESHEETS.put(testUser.getUsername(), new ArrayList<>());
    }
}
