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

@WebServlet("/edit")
public class EditTimesheetServlet extends HttpServlet {

    /**
     * Handles the GET request to show the edit form.
     * It fetches the specific timesheet entry and forwards it to the JSP.
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            int index = Integer.parseInt(request.getParameter("index"));
            User user = (User) session.getAttribute("user");
            List<TimeSheet> userTimesheets = DataStore.TIMESHEETS.get(user.getUsername());

            // Check if the index is valid for the user's timesheet list
            if (userTimesheets != null && index >= 0 && index < userTimesheets.size()) {
                TimeSheet entryToEdit = userTimesheets.get(index);

                // Set attributes that the JSP will use to populate the form
                request.setAttribute("entry", entryToEdit);
                request.setAttribute("index", index);

                // Forward the request to the JSP page
                request.getRequestDispatcher("edit.jsp").forward(request, response);
            } else {
                // If index is invalid, redirect back to the main view
                response.sendRedirect("view.jsp");
            }
        } catch (NumberFormatException e) {
            // If 'index' parameter is not a valid number, redirect
            response.sendRedirect("view.jsp");
        }
    }

    /**
     * Handles the POST request to update the timesheet entry.
     * It receives the form data and updates the entry in the DataStore.
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            // Retrieve all the data from the submitted form
            int index = Integer.parseInt(request.getParameter("index"));
            String date = request.getParameter("date");
            String task = request.getParameter("task");
            int hours = Integer.parseInt(request.getParameter("hours"));

            User user = (User) session.getAttribute("user");
            List<TimeSheet> userTimesheets = DataStore.TIMESHEETS.get(user.getUsername());

            // Find the original entry and update its properties
            if (userTimesheets != null && index >= 0 && index < userTimesheets.size()) {
                TimeSheet entryToUpdate = userTimesheets.get(index);
                entryToUpdate.setDate(date);
                entryToUpdate.setTask(task);
                entryToUpdate.setHours(hours);
            }
        } catch (Exception e) {
            // Log the error for debugging
            e.printStackTrace();
        }
        // Redirect back to the main view to see the changes
        response.sendRedirect("view.jsp");
    }
}
