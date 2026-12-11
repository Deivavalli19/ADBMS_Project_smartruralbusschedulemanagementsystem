package srbsms;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;

public class Main {
	public static void main(String[] args) {
		Connection con = null;
		try {
			con = DatabaseConnection.getConnection();
			if (con != null) {
				System.out.println("=================================");
				System.out.println("SRBSMS DATABASE CONNECTED");
				System.out.println("=================================");
				Statement stmt = con.createStatement();
				ResultSet rs = stmt.executeQuery("SELECT * FROM Bus");
				System.out.println("\nBUS INFORMATION");
				System.out.println("---------------------------------");
				while (rs.next()) {
					System.out.println("Bus ID: " + rs.getInt("Bus_ID"));
					System.out.println("Bus Number: " + rs.getString("Bus_Number"));
					System.out.println("Bus Name: " + rs.getString("Bus_Name"));
					System.out.println("---------------------------------");
				}
				rs.close();
				stmt.close();
				con.close();
			} else {
				System.out.println("Database connection failed.");
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
}