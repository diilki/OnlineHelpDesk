package smartdesk;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class ArticleController {
	//connect DB
		private static boolean isSuccess;
		private static Connection con = null;
		private static Statement stmt = null;
		private static ResultSet rs = null;

		//insert data function
	public static boolean insertdata(String title,String date,String content) {
			
			boolean isSuccess = false;
			try {
				//DB connection call
				con=DBConnection.getConnection();
				stmt=con.createStatement();
				
				//SQL QUERY
				String sql = "insert into article values(0,'"+title+"','"+date+"','"+content+"')";
			    int rs = stmt.executeUpdate(sql);
			    if(rs>0) {
			    	isSuccess = true;
			    }
			    else {
			    	isSuccess = false;
			    }
			    
			  }catch(Exception e) {
			    	e.printStackTrace();
			}
			return isSuccess;
		}
		
		//read operation getById function
	public static List <ArticleModel> getByid (String aId){
		
		int convertedID = Integer.parseInt(aId);
		
		ArrayList <ArticleModel> article = new ArrayList <>();
		
		try {
			//DBConnection
			con=DBConnection.getConnection();
			stmt=con.createStatement();
			
			//Query
			String sql = "SELECT * FROM article WHERE aid = '"+convertedID+"'";

			
			rs = stmt.executeQuery(sql);
			
			while(rs.next()) {
				int aid = rs.getInt(1);
				String title = rs.getString(2);
				String date =rs.getString(3);
				String content = rs.getString(4);
				
				ArticleModel at = new ArticleModel(aid,title,date,content);
				article.add(at);
			}
			
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return article;
		
	}
	
	//GetAllData read operation
	public static List <ArticleModel> getAllarticle(){
		ArrayList <ArticleModel> articles = new ArrayList <>();
		
		try {
			//DBConnection
			con=DBConnection.getConnection();
			stmt=con.createStatement();
			
			//Query
			String sql = "select * from article ";
			
			rs = stmt.executeQuery(sql);
			
			while(rs.next()) {
				int aid = rs.getInt(1);
				String title = rs.getString(2);
				String date =rs.getString(3);
				String content = rs.getString(4);
				
				ArticleModel at = new ArticleModel(aid,title,date,content);
				articles.add(at);
			}
			
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return articles;
		
		
	}
	//Update Data  Function
	public static boolean updatedata(String aid,String content) {
		try {
			//DBConnection
			con=DBConnection.getConnection();
			stmt=con.createStatement();
			
			//SQL Query
			String sql = "UPDATE article SET content = '" + content + "' WHERE aid = '" + aid + "'";

			
			int rs = stmt.executeUpdate(sql);
			
			if(rs>0) {
		    	isSuccess = true;
		    }
		    else {
		    	isSuccess = false;
		    }
			
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return isSuccess;
	
	}
	
	//Delete data function
	public static boolean deletedata(String aid) {
		int convID = Integer.parseInt(aid);
	try {
		//DBConnection
		con=DBConnection.getConnection();
		stmt=con.createStatement();
		
		String sql = "delete from article where aid='"+convID+"'";
		int rs = stmt.executeUpdate(sql);
		
		if(rs>0) {
	    	isSuccess = true;
	    }
	    else {
	    	isSuccess = false;
	    }
		
	}
	catch(Exception e) {
		e.printStackTrace();
	}
	return isSuccess;
	}
}
	
