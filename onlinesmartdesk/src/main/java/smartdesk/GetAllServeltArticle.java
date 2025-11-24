package smartdesk;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/GetAllServeltArticle")
public class GetAllServeltArticle extends HttpServlet {
	private static final long serialVersionUID = 1L;
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	   doGet(request,response);
	}
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    	 List <ArticleModel> allarticles = ArticleController.getAllarticle();
  	     request.setAttribute("allarticles", allarticles);
  	   
  	     RequestDispatcher dispatcher =request.getRequestDispatcher("articleDetails.jsp");
  	     dispatcher.forward(request, response);
    }

}
