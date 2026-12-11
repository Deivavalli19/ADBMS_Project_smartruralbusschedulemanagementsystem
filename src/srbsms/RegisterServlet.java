package srbsms;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String username = request.getParameter("username");
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		String confirmPassword = request.getParameter("confirmPassword");

		if (password == null || !password.equals(confirmPassword)) {
			response.sendRedirect(request.getContextPath() + "/register.jsp?error=Passwords do not match");
			return;
		}

		try (Connection con = DatabaseConnection.getConnection()) {
			String checkSql = "SELECT User_ID FROM `User` WHERE User_Name = ? OR Email = ?";
			try (PreparedStatement checkPs = con.prepareStatement(checkSql)) {
				checkPs.setString(1, username);
				checkPs.setString(2, email);
				try (ResultSet rs = checkPs.executeQuery()) {
					if (rs.next()) {
						response.sendRedirect(
								request.getContextPath() + "/register.jsp?error=Username or Email already registered");
						return;
					}
				}
			}

			int newUserId = 1;
			String maxIdSql = "SELECT COALESCE(MAX(User_ID), 0) + 1 AS next_id FROM `User`";
			try (PreparedStatement maxPs = con.prepareStatement(maxIdSql); ResultSet rs = maxPs.executeQuery()) {
				if (rs.next()) {
					newUserId = rs.getInt("next_id");
				}
			}

			String insertSql = "INSERT INTO `User` (User_ID, User_Name, Email, Password, Role) VALUES (?, ?, ?, ?, 'User')";
			try (PreparedStatement insertPs = con.prepareStatement(insertSql)) {
				insertPs.setInt(1, newUserId);
				insertPs.setString(2, username);
				insertPs.setString(3, email);
				insertPs.setString(4, password);
				insertPs.executeUpdate();
			}

			response.sendRedirect(
					request.getContextPath() + "/login.jsp?success=Registration successful! Please login");
		} catch (Exception e) {
			e.printStackTrace();
			response.sendRedirect(
					request.getContextPath() + "/register.jsp?error=Registration failed. Please try again.");
		}
	}
}