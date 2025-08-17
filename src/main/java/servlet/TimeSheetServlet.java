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

@WebServlet("/TimesheetServlet")
public class TimeSheetServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);

        // Security check: if no session or user, redirect to login
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        String username = user.getUsername();

        // Get form parameters
        String date = request.getParameter("date");
        String task = request.getParameter("task");
        int hours = Integer.parseInt(request.getParameter("hours"));

        // Create a new timesheet entry with the user's username
        TimeSheet ts = new TimeSheet(username, date, task, hours);

        // Get the specific list for this user and add the new entry
        List<TimeSheet> userTimesheets = DataStore.TIMESHEETS.get(username);
        if (userTimesheets != null) {
            userTimesheets.add(ts);
        }

        response.sendRedirect("view.jsp");
    }
}
