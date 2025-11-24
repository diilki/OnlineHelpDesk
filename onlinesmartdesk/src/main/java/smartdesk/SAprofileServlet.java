package smartdesk;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/profileServlet")
public class SAprofileServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		processRequest(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		processRequest(request, response);
	}
	
	private void processRequest(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		SAModel sessionUser = (SAModel) request.getSession().getAttribute("user");
		
		if(sessionUser != null) {
			// Get updated data from DB using ID
			String id = String.valueOf(sessionUser.getId());
			List<SAModel> userDetails = SAController.getById(id);
			
			if (!userDetails.isEmpty()) {
				SAModel updatedUser = userDetails.get(0);
				
				// Update session and request with fresh data
				request.getSession().setAttribute("user", updatedUser);
				request.setAttribute("user", updatedUser);
				
				request.getRequestDispatcher("SAprofile.jsp").forward(request, response);
			} else {
				response.sendRedirect("error.jsp");
			}
		} else {
			response.sendRedirect("SAlogin.jsp");
		}
	}
}
