package servlet;

import datastore.DataStore;
import model.TimeSheet;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/delete")
public class DeleteTimesheetServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        List<TimeSheet> userTimesheets = DataStore.TIMESHEETS.get(user.getUsername());

        try {
            int index = Integer.parseInt(request.getParameter("index"));

            // Check bounds before removing to prevent errors
            if (userTimesheets != null && index >= 0 && index < userTimesheets.size()) {
                userTimesheets.remove(index);
            }
        } catch (NumberFormatException e) {
            // This catches cases where the 'index' parameter is not a valid number.
            // Log the error or handle it as needed.
            System.err.println("Invalid index parameter for delete operation.");
        }

        response.sendRedirect("view.jsp");
    }
}
