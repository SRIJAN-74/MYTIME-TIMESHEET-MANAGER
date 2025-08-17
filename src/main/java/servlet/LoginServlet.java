package servlet;

import datastore.DataStore;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        User user = DataStore.USERS.get(username);


        if (user != null && user.getPassword().equals(password)) {
            // Create a new session for the user
            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            // Redirect to the main view page on successful login
            response.sendRedirect("view.jsp");
        } else {
            // If login fails, forward back to the login page with an error message
            request.setAttribute("error", "Invalid username or password.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}
