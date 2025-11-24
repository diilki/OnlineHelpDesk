package smartdesk;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/userDeleteServlet")
public class SADeleteServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
  
protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String id = request.getParameter("id");
		boolean isTrue;
		isTrue = SAController.deleteAccount(id);
		
		if(isTrue == true) {
			
			String alertMessage = "Data Deleted Successfully";
			response.getWriter().println("<script>alert('"+alertMessage+"'); window.location.href='userGetServlet';</script>");
		}
		else {
			List<SAModel> userDetails = SAController.getById(id);
			request.setAttribute("employeeDetails", userDetails);
			
			RequestDispatcher dispatcher = request.getRequestDispatcher("Wrong.jsp") ;
			dispatcher.forward(request, response);
		}
	}

}
