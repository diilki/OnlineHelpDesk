package smartdesk;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/UpdateReplyServlet")
public class UpdateReplyServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
        String reply = request.getParameter("reply");

        boolean isUpdated = ticketcontroller.updateReply(id, reply);

        if (isUpdated) {
            response.sendRedirect("GetAllServlet");
        } else {
            response.getWriter().println("<script>alert('Update failed!'); window.location='GetAllServlet';</script>");
        }
    }
}
