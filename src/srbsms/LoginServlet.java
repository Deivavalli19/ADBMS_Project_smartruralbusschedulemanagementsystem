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
import javax.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String username = request.getParameter("username");
		String password = request.getParameter("password");
		String sql = "SELECT User_Name, Role FROM `USER` WHERE User_Name = ? AND Password = ?";

		try (Connection con = DatabaseConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, username);
			ps.setString(2, password);
			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				String role = rs.getString("Role");
				HttpSession session = request.getSession();
				session.setAttribute("user", username);
				session.setAttribute("role", role);

				if ("ADMIN".equalsIgnoreCase(role)) {
					response.sendRedirect(request.getContextPath() + "/admin-dashboard.jsp");
				} else {
					response.sendRedirect(request.getContextPath() + "/home.jsp");
				}
			} else {
				response.sendRedirect(request.getContextPath() + "/login.jsp?error=Invalid username or password");
			}
		} catch (Exception e) {
			e.printStackTrace();
			response.sendRedirect(request.getContextPath() + "/login.jsp?error=Database connection error");
		}
	}
}