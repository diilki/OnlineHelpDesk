package smartdesk;

import java.sql.Connection;

import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class SAController {

	//Connect DB
	private static boolean isSuccess;
	private static Connection con = null;
	private static Statement stmt = null;
	private static ResultSet rs = null;
	
	//insert data function
	public static boolean insertdata(String name, String age, String phone, String gender, String gmail, String password) {
				
		boolean isSuccess =  false;
		
		try {
			//DB CONNECTION CALL
			con = DBConnection.getConnection();
			stmt=con.createStatement();
					
			//SQL QUERY
			String sql = "insert into agent values(0, '"+name+"', '"+age+"', '"+phone+"', '"+gender+"' ,'"+gmail+"', '"+password+"')";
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
	
//login validate
	public static List<SAModel> loginValidate(String gmail, String password){
		
		ArrayList<SAModel> user = new ArrayList<>();
		try {
			//DB CONNECTION CALL
			con = DBConnection.getConnection();
			stmt = con.createStatement();
			
			String sql = "select * from agent where "+" gmail= '"+gmail+"'and password = '"+password+"'";
			
			rs = stmt.executeQuery(sql);
			
			if(rs.next()) {
				int id = rs.getInt(1);
				String name = rs.getString(2);
				int age = rs.getInt(3);
				String phone = rs.getString(4);
				String gender = rs.getString(5);
				String email = rs.getString(6);
				String pass = rs.getString(7);
				
				SAModel u = new SAModel(id, name, age, phone, gender, email, pass);
				
				user.add(u);
			}
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		return user;
	}
	
	//Display user
	public static List<SAModel>userProfile(String Id){
		int convertID = Integer.parseInt(Id);
		
		ArrayList<SAModel> user = new ArrayList<>();
		
		try {
			//DB CONNECTION CALL
			con = DBConnection.getConnection();
			stmt=con.createStatement();
			
			String sql = "select * from agent where id = '"+convertID+"' ";
			rs = stmt.executeQuery(sql);
			
			if(rs.next()) {
				int id = rs.getInt(1);
				String name = rs.getString(2);
				int age = rs.getInt(3);
				String phone = rs.getString(4);
				String gender = rs.getString(5);
				String gmail = rs.getString(6);
				String password = rs.getString(7);
				
				SAModel u = new SAModel(id, name, age, phone, gender, gmail, password);
				
				user.add(u);
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
		return user;
	}
	//GetById
			public static List<SAModel> getById(String Id){
				
				int convertedID = Integer.parseInt(Id);
				
				ArrayList <SAModel> user = new ArrayList<>();
				
				try {
					//DBConnection
					con = DBConnection.getConnection();
					stmt = con.createStatement();
					
					//SQL Query
					String sql = "SELECT * FROM agent WHERE id = '"+convertedID+"'";

					
					rs = stmt.executeQuery(sql);
					
					while(rs.next()) {
						int id = rs.getInt(1);
						String name = rs.getString(2);
						int age = rs.getInt(3);
						String phone = rs.getString(4);
						String gender = rs.getString(5);
						String gmail = rs.getString(6);
						String password = rs.getString(7);
						
						SAModel u = new SAModel(id, name, age, phone, gender, gmail, password);
						user.add(u);
					}
				}
				catch(Exception e) {
					e.printStackTrace();
				}
				return user;
			}

	
	
	//user profile update
	public static boolean updateprofile(String id, String name, String age, String phone, String gender, String gmail, String password) {
	try {
		//DBConnection
		con = DBConnection.getConnection();
		stmt = con.createStatement();
		
		//SQL Query
		String sql = "UPDATE agent SET phone = '"+phone+"', password = '"+password+"' "
				+ "WHERE id = '"+id+"'";

		
		int rs = stmt.executeUpdate(sql);
		
			if(rs > 0) {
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
	
	//Delete data
	public static boolean deleteAccount(String id) {
		int convID = Integer.parseInt(id);
		try {
			//DBConnection
			con = DBConnection.getConnection();
			stmt = con.createStatement();
			
			String sql = "delete from agent where id = '"+convID+"'";
			
			int rs = stmt.executeUpdate(sql);
			
			if(rs > 0) {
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


			


