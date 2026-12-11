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

@WebServlet("/adminAction")
public class AdminServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		request.setCharacterEncoding("UTF-8");
		String action = request.getParameter("action");

		try (Connection con = DatabaseConnection.getConnection()) {
			if (con == null) {
				response.sendRedirect(
						request.getContextPath() + "/admin-dashboard.jsp?error=Database Connection Failed");
				return;
			}

			if ("addCompleteSchedule".equals(action)) {
				int busId = Integer.parseInt(request.getParameter("busId").trim());
				String busNumber = request.getParameter("busNumber").trim();
				String busName = request.getParameter("busName").trim();
				String source = request.getParameter("source").trim();
				String destination = request.getParameter("destination").trim();
				double distance = Double.parseDouble(request.getParameter("distance").trim());
				String departure = request.getParameter("departure").trim();
				String arrival = request.getParameter("arrival").trim();

				// 1. Insert or update Bus
				String busSql = "INSERT INTO Bus (Bus_ID, Bus_Number, Bus_Name) VALUES (?, ?, ?) "
						+ "ON DUPLICATE KEY UPDATE Bus_Number = VALUES(Bus_Number), Bus_Name = VALUES(Bus_Name)";
				try (PreparedStatement psBus = con.prepareStatement(busSql)) {
					psBus.setInt(1, busId);
					psBus.setString(2, busNumber);
					psBus.setString(3, busName);
					psBus.executeUpdate();
				}

				// 2. Check or create Route
				int routeId = -1;
				String checkRouteSql = "SELECT Route_ID FROM Route WHERE LOWER(TRIM(Source)) = LOWER(TRIM(?)) AND LOWER(TRIM(Destination)) = LOWER(TRIM(?))";
				try (PreparedStatement psCheck = con.prepareStatement(checkRouteSql)) {
					psCheck.setString(1, source);
					psCheck.setString(2, destination);
					try (ResultSet rs = psCheck.executeQuery()) {
						if (rs.next()) {
							routeId = rs.getInt("Route_ID");
						}
					}
				}

				if (routeId == -1) {
					String maxRouteSql = "SELECT COALESCE(MAX(Route_ID), 0) + 1 AS next_id FROM Route";
					try (PreparedStatement psMax = con.prepareStatement(maxRouteSql);
							ResultSet rs = psMax.executeQuery()) {
						if (rs.next()) {
							routeId = rs.getInt("next_id");
						}
					}

					String insertRouteSql = "INSERT INTO Route (Route_ID, Source, Destination, Distance) VALUES (?, ?, ?, ?)";
					try (PreparedStatement psRoute = con.prepareStatement(insertRouteSql)) {
						psRoute.setInt(1, routeId);
						psRoute.setString(2, source);
						psRoute.setString(3, destination);
						psRoute.setDouble(4, distance);
						psRoute.executeUpdate();
					}
				}

				// 3. Insert Schedule
				int scheduleId = 1;
				String maxSchedSql = "SELECT COALESCE(MAX(Schedule_ID), 0) + 1 AS next_id FROM Schedule";
				try (PreparedStatement psMaxSched = con.prepareStatement(maxSchedSql);
						ResultSet rs = psMaxSched.executeQuery()) {
					if (rs.next()) {
						scheduleId = rs.getInt("next_id");
					}
				}

				String insertSchedSql = "INSERT INTO Schedule (Schedule_ID, Bus_ID, Route_ID, Departure_Time, Arrival_Time) VALUES (?, ?, ?, ?, ?)";
				try (PreparedStatement psSched = con.prepareStatement(insertSchedSql)) {
					psSched.setInt(1, scheduleId);
					psSched.setInt(2, busId);
					psSched.setInt(3, routeId);
					psSched.setString(4, departure);
					psSched.setString(5, arrival);
					psSched.executeUpdate();
				}

				response.sendRedirect(request.getContextPath() + "/admin-dashboard.jsp?success=Bus " + busNumber
						+ " added successfully!");
				return;
			}

			response.sendRedirect(request.getContextPath() + "/admin-dashboard.jsp");

		} catch (Exception e) {
			e.printStackTrace();
			response.sendRedirect(request.getContextPath() + "/admin-dashboard.jsp?error=Error: "
					+ java.net.URLEncoder.encode(e.getMessage(), "UTF-8"));
		}
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		response.sendRedirect(request.getContextPath() + "/admin-dashboard.jsp");
	}
}