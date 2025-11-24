package smartdesk;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class feedbackcontroller {
	
	//Connect DB
	
		private static boolean isSuccess;
		private static Connection con = null;
		private static Statement stmt = null;
		private static ResultSet rs = null;
		
		//Insert data function
		
		public static boolean insertdata (String name,String email,String contact,String ratingStr,String comments,String reply) {
			
			boolean isSuccess = false;
			try {
				
				//DBConnection CALL
				con = DBConnection.getConnection();
				stmt=con.createStatement();
				
				//SQL QUERY
				String sql = "insert into feedback values(0,'"+name+"','"+email+"','"+contact+"','"+ratingStr+"','"+comments+"','"+reply+"')";
				int rs = stmt.executeUpdate(sql);
				if(rs > 0) {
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
		public static List<feedbackModel> getById(String Id) {
		    int convertedID = Integer.parseInt(Id);
		    ArrayList<feedbackModel> feedback = new ArrayList<>();
		    try {
		        con = DBConnection.getConnection();
		        stmt = con.createStatement();

		        // Fix: added = after 'id'
		        String sql = "SELECT * FROM feedback WHERE id = '" + convertedID + "'";
		        rs = stmt.executeQuery(sql);

		        while (rs.next()) {
		            int id = rs.getInt(1);
		            String name = rs.getString(2);
		            String email = rs.getString(3);
		            String contact = rs.getString(4);
		            String  ratingStr= rs.getString(5);
		            String comments = rs.getString(6);
		            String reply=rs.getString(6);

		            feedbackModel feed = new feedbackModel(id, name, email, contact,ratingStr ,comments,reply);
		            feedback.add(feed);
		        }
		    } catch (Exception e) {
		        e.printStackTrace();
		    }
		    return feedback;

}
}
