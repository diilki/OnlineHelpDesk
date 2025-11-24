package smartdesk;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/FeedBackInsertServlet")
public class FeedBackInsertServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String contact = request.getParameter("contact");
        String ratingStr = request.getParameter("rating");
        String comments = request.getParameter("comments");
        String reply = request.getParameter("reply");
        

        // Server-side validation
        if (name.isEmpty() || email.isEmpty() || comments.isEmpty()) {
            response.getWriter().println("<script>alert('Name, Email, and Comments are required.');window.history.back();</script>");
            return;
        }

        if (!email.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {
            response.getWriter().println("<script>alert('Invalid email format.');window.history.back();</script>");
            return;
        }

        if (!contact.isEmpty() && !contact.matches("\\d{10}")) {
            response.getWriter().println("<script>alert('Contact number must be  10 digits.');window.history.back();</script>");
            return;
        }

        int rating = 0;
        try {
            rating = Integer.parseInt(ratingStr);
        } catch (NumberFormatException e) {
            response.getWriter().println("<script>alert('Invalid rating.');window.history.back();</script>");
            return;
        }

        boolean isTrue = feedbackcontroller.insertdata(name, email, contact, ratingStr, comments,reply);

        if (isTrue) {
            response.getWriter().println("<script>alert('Submission Successful'); window.location='feedback.jsp';</script>");
        } else {
            RequestDispatcher dis2 = request.getRequestDispatcher("wrong.jsp");
            dis2.forward(request, response);
        }
    }
}




