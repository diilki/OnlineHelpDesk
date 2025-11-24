package smartdesk;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class ticketcontroller {
	
	//Connect DB
	
	private static boolean isSuccess;
	private static Connection con = null;
	private static Statement stmt = null;
	private static ResultSet rs = null;
	
	//Insert data function
	
	public static boolean insertdata (String name,String contactno,String email,String description,String reply) {
		
		boolean isSuccess = false;
		try {
			
			//DBConnection CALL
			con = DBConnection.getConnection();
			stmt=con.createStatement();
			
			//SQL QUERY
			String sql = "insert into ticket values(0,'"+name+"','"+contactno+"','"+email+"','"+description+"','"+reply+"')";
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
	public static List<ticketModel> getById(String Id) {
	    int convertedID = Integer.parseInt(Id);
	    ArrayList<ticketModel> ticket = new ArrayList<>();
	    try {
	        con = DBConnection.getConnection();
	        stmt = con.createStatement();

	        // Fix: added = after 'id'
	        String sql = "SELECT * FROM ticket WHERE id = '" + convertedID + "'";
	        rs = stmt.executeQuery(sql);

	        while (rs.next()) {
	            int id = rs.getInt(1);
	            String name = rs.getString(2);
	            String contactno = rs.getString(3);
	            String email = rs.getString(4);
	            String description = rs.getString(5);
	            String reply = rs.getString(6);

	            ticketModel tkt = new ticketModel(id, name, contactno, email, description,reply);
	            ticket.add(tkt);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return ticket;
	}

    	
    	//GetAll data
    public static List<ticketModel> getAllticket (){
    	
    	ArrayList <ticketModel> tickets = new ArrayList<>();
    	try {
     	   //DBconnector
     		con = DBConnection.getConnection();
 			stmt=con.createStatement();
 			
 			//query
 			String sql = "select * from  ticket";
 			
 			rs = stmt.executeQuery(sql);
 			while(rs.next()) {
 				int id = rs.getInt(1);
 				String name =rs.getString(2);
 				String contactno =rs.getString(3);
 				String email =rs.getString(4);
 				String description =rs.getString(5);
 				String reply = rs.getString(6);
 				
 				ticketModel tkt = new ticketModel(id,name,contactno,email,description,reply);
 				tickets.add(tkt);
 			}
     	}
     	catch(Exception e) {
     		
     		e.printStackTrace();
     	}
     	return tickets;
    	
    }
    
    public static boolean updateReply(String id, String reply) {
        boolean isSuccess = false;
        try {
            con = DBConnection.getConnection();
            stmt = con.createStatement();
            String sql = "UPDATE ticket SET reply = '" + reply + "' WHERE id = '" + id + "'";
            int rs = stmt.executeUpdate(sql);
            if (rs > 0) {
                isSuccess = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return isSuccess;
    }

    public static boolean deleteReplyById(String id) {
        boolean isSuccess = false;
        try {
            con = DBConnection.getConnection();
            stmt = con.createStatement();
            String sql = "DELETE FROM ticket WHERE id = '" + id + "'";
            int rs = stmt.executeUpdate(sql);
            if (rs > 0) {
                isSuccess = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return isSuccess;
    }


    	
}
