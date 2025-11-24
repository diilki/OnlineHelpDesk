package smartdesk;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/loginServlet")
public class SAloginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		String gmail = request.getParameter("gmail");
		String password = request.getParameter("password");
		
		try {
			List<SAModel> userlogin = SAController.loginValidate(gmail, password);
			if(userlogin != null && !userlogin.isEmpty()) {
				
				request.getSession().setAttribute("user", userlogin.get(0));
				response.sendRedirect("SupportAgentDashboard.jsp");
				
			}
			else {
				String alertMessage = "Invalid Credentials, Please try again!";
				response.getWriter().println("<script>alert('"+alertMessage+"');window.location.href= 'SAlogin.jsp'</script>");
			}
					
		}catch(Exception e) {
			e.printStackTrace();
		}
	}
}
