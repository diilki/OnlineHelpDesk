package smartdesk;


import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/deleteReply")
public class DeleteReplyServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");

        boolean isDeleted = ticketcontroller.deleteReplyById(id);

        if (isDeleted) {
            response.sendRedirect("GetAllServlet");
        } else {
            response.getWriter().println("<script>alert('Delete failed!'); window.location='GetAllServlet';</script>");
        }
    }
}

