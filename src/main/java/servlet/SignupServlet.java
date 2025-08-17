package servlet;

import datastore.DataStore;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;

@WebServlet("/signup")
public class SignupServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        // --- Validation ---
        // 1. Check if passwords match
        if (!password.equals(confirmPassword)) {
            request.setAttribute("error", "Passwords do not match.");
            request.getRequestDispatcher("signup.jsp").forward(request, response);
            return;
        }

        // 2. Check if username (email) is already taken
        if (DataStore.USERS.containsKey(username)) {
            request.setAttribute("error", "This email address is already registered.");
            request.getRequestDispatcher("signup.jsp").forward(request, response);
            return;
        }

        // --- If validation passes, create the new user ---
        User newUser = new User(username, password);
        DataStore.USERS.put(newUser.getUsername(), newUser);

        // Also create an empty list for their timesheets
        DataStore.TIMESHEETS.put(newUser.getUsername(), new ArrayList<>());

        // Redirect to login page with a success message (optional, using a query parameter)
        response.sendRedirect("login.jsp?signup=success");
    }
}


