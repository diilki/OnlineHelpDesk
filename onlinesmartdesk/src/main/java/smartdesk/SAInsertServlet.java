package smartdesk;

import java.io.IOException;
import java.util.regex.Pattern;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/UserInsertServlet")
public class SAInsertServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	private static final Pattern emailPattern = Pattern.compile("^[\\w.-]+@[\\w.-]+\\.\\w{2,}$");
	private static final Pattern phonePattern = Pattern.compile("^\\d{10}$");
	private static final Pattern agePattern = Pattern.compile("^\\d{1,3}$");

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		String name = request.getParameter("name");
		String age = request.getParameter("age");
		String phone = request.getParameter("phone");
		String gender = request.getParameter("gender");
		String gmail = request.getParameter("gmail");
		String password = request.getParameter("password");

		// Field-specific validation
		if (name == null || name.trim().isEmpty()) {
			showAlert(response, "Name cannot be empty.");
			return;
		}

		if (age == null || !agePattern.matcher(age).matches()) {
			showAlert(response, "Invalid age. Please enter a valid number.");
			return;
		}

		if (phone == null || !phonePattern.matcher(phone).matches()) {
			showAlert(response, "Invalid phone number. It must be exactly 10 digits.");
			return;
		}

		if (gender == null || gender.trim().isEmpty()) {
			showAlert(response, "Gender cannot be empty.");
			return;
		}
		

		if (gmail == null || !emailPattern.matcher(gmail).matches()) {
			showAlert(response, "Invalid email format.");
			return;
		}

		if (password == null || password.length() < 6) {
			showAlert(response, "Password must be at least 6 characters long.");
			return;
		}

		// Proceed to insert if all inputs are valid
		boolean isTrue = SAController.insertdata(name, age, phone, gender, gmail, password);

		if (isTrue) {
			String alertMessage = "Registered Successfully";
			response.getWriter().println("<script>alert('" + alertMessage + "'); window.location.href='SAlogin.jsp'</script>");
		} else {
			RequestDispatcher dis2 = request.getRequestDispatcher("wrong.jsp");
			dis2.forward(request, response);
		}
	}

	// Helper method to show alert and go back
	private void showAlert(HttpServletResponse response, String message) throws IOException {
		response.getWriter().println("<script>alert('" + message + "'); window.history.back();</script>");
	}
}
