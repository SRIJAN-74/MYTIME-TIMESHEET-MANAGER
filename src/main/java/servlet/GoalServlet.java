package servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/setGoal")
public class GoalServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            int weeklyGoal = Integer.parseInt(request.getParameter("weeklyGoal"));
            // Store the goal in the user's session
            session.setAttribute("weeklyGoal", weeklyGoal);
        } catch (NumberFormatException e) {
            // Handle cases where input is not a valid number
            e.printStackTrace();
        }

        response.sendRedirect("goals.jsp");
    }
}
