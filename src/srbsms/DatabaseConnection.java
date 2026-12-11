package srbsms;

import java.sql.Connection;
import java.sql.DriverManager;

public class DatabaseConnection {

	public static Connection getConnection() {

		String url = "jdbc:mysql://localhost:3306/SRBSMS_DB";
		String username = "root";
		String password = "root123";

		try {

			Class.forName("com.mysql.cj.jdbc.Driver");

			System.out.println("MySQL Driver Loaded Successfully");

			Connection con = DriverManager.getConnection(url, username, password);

			System.out.println("SRBSMS Database Connected Successfully");

			return con;

		} catch (Exception e) {

			System.out.println("Database Connection Failed");

			e.printStackTrace();

			return null;
		}
	}
}