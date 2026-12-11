package srbsms;

public class Schedule {
	private int scheduleId;
	private int busId;
	private int routeId;
	private String departureTime;
	private String arrivalTime;

	public Schedule() {
	}

	public Schedule(int scheduleId, int busId, int routeId, String departureTime, String arrivalTime) {
		this.scheduleId = scheduleId;
		this.busId = busId;
		this.routeId = routeId;
		this.departureTime = departureTime;
		this.arrivalTime = arrivalTime;
	}

	public int getScheduleId() {
		return scheduleId;
	}

	public void setScheduleId(int scheduleId) {
		this.scheduleId = scheduleId;
	}

	public int getBusId() {
		return busId;
	}

	public void setBusId(int busId) {
		this.busId = busId;
	}

	public int getRouteId() {
		return routeId;
	}

	public void setRouteId(int routeId) {
		this.routeId = routeId;
	}

	public String getDepartureTime() {
		return departureTime;
	}

	public void setDepartureTime(String departureTime) {
		this.departureTime = departureTime;
	}

	public String getArrivalTime() {
		return arrivalTime;
	}

	public void setArrivalTime(String arrivalTime) {
		this.arrivalTime = arrivalTime;
	}
}