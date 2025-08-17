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
import java.io.PrintWriter;
import java.util.List;

@WebServlet("/export")
public class ExportServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        List<TimeSheet> userTimesheets = DataStore.TIMESHEETS.get(user.getUsername());

        // Set response headers to trigger a file download
        response.setContentType("text/csv");
        response.setHeader("Content-Disposition", "attachment; filename=\"timesheet_" + user.getUsername() + ".csv\"");

        try (PrintWriter writer = response.getWriter()) {
            // Write CSV header row
            writer.println("Date,Task,Hours");

            // Write data rows, enclosing tasks in quotes to handle commas within the task
            if (userTimesheets != null) {
                for (TimeSheet ts : userTimesheets) {
                    // This format correctly handles tasks that might contain commas
                    writer.printf("%s,\"%s\",%d\n",
                            ts.getDate(),
                            ts.getTask().replace("\"", "\"\""), // Escapes double quotes within the task
                            ts.getHours());
                }
            }
        } catch (Exception e) {
            // Log any exception that occurs during the export process
            e.printStackTrace();
        }
    }
}
