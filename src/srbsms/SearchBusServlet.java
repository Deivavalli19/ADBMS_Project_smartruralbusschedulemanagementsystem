package srbsms;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/searchBus")
public class SearchBusServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	private void searchBus(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		request.setCharacterEncoding("UTF-8");
		String source = request.getParameter("source");
		String destination = request.getParameter("destination");

		request.setAttribute("source", source);
		request.setAttribute("destination", destination);

		if (source == null || destination == null || source.trim().isEmpty() || destination.trim().isEmpty()) {
			request.setAttribute("busFound", false);
			request.setAttribute("message", "Please select source and destination.");
			request.getRequestDispatcher("search-results.jsp").forward(request, response);
			return;
		}

		// Option A: Matches ONLY the exact source and destination selected
		String sql = "SELECT s.Schedule_ID, b.Bus_Number, b.Bus_Name, " + "r.Source, r.Destination, r.Distance, "
				+ "s.Departure_Time, s.Arrival_Time " + "FROM Schedule s " + "JOIN Bus b ON s.Bus_ID = b.Bus_ID "
				+ "JOIN Route r ON s.Route_ID = r.Route_ID " + "WHERE LOWER(TRIM(r.Source)) = LOWER(TRIM(?)) "
				+ "  AND LOWER(TRIM(r.Destination)) = LOWER(TRIM(?)) " + "ORDER BY s.Departure_Time ASC";

		try (Connection con = DatabaseConnection.getConnection()) {
			if (con == null) {
				request.setAttribute("busFound", false);
				request.setAttribute("message", "Database connection error.");
				request.getRequestDispatcher("search-results.jsp").forward(request, response);
				return;
			}

			try (PreparedStatement ps = con.prepareStatement(sql)) {
				ps.setString(1, source.trim());
				ps.setString(2, destination.trim());

				List<Map<String, Object>> scheduleList = new ArrayList<>();
				try (ResultSet rs = ps.executeQuery()) {
					while (rs.next()) {
						Map<String, Object> map = new HashMap<>();
						map.put("scheduleId", rs.getInt("Schedule_ID"));
						map.put("busNumber", rs.getString("Bus_Number"));
						map.put("busName", rs.getString("Bus_Name"));
						map.put("source", rs.getString("Source"));
						map.put("destination", rs.getString("Destination"));
						map.put("distance", rs.getDouble("Distance"));
						map.put("departure", rs.getString("Departure_Time"));
						map.put("arrival", rs.getString("Arrival_Time"));
						scheduleList.add(map);
					}
				}

				if (!scheduleList.isEmpty()) {
					request.setAttribute("busFound", true);
					request.setAttribute("scheduleList", scheduleList);
				} else {
					request.setAttribute("busFound", false);
				}
			}
			request.getRequestDispatcher("search-results.jsp").forward(request, response);

		} catch (Exception e) {
			e.printStackTrace();
			request.setAttribute("busFound", false);
			request.setAttribute("message", "Error: " + e.getMessage());
			request.getRequestDispatcher("search-results.jsp").forward(request, response);
		}
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		searchBus(request, response);
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		searchBus(request, response);
	}
}