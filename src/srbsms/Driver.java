package srbsms;

public class Driver {
	private int driverId;
	private String driverName;
	private int age;
	private String phoneNumber;
	private double salary;
	private int busId;

	public Driver() {
	}

	public Driver(int driverId, String driverName, int age, String phoneNumber, double salary, int busId) {
		this.driverId = driverId;
		this.driverName = driverName;
		this.age = age;
		this.phoneNumber = phoneNumber;
		this.salary = salary;
		this.busId = busId;
	}

	public int getDriverId() {
		return driverId;
	}

	public void setDriverId(int driverId) {
		this.driverId = driverId;
	}

	public String getDriverName() {
		return driverName;
	}

	public void setDriverName(String driverName) {
		this.driverName = driverName;
	}

	public int getAge() {
		return age;
	}

	public void setAge(int age) {
		this.age = age;
	}

	public String getPhoneNumber() {
		return phoneNumber;
	}

	public void setPhoneNumber(String phoneNumber) {
		this.phoneNumber = phoneNumber;
	}

	public double getSalary() {
		return salary;
	}

	public void setSalary(double salary) {
		this.salary = salary;
	}

	public int getBusId() {
		return busId;
	}

	public void setBusId(int busId) {
		this.busId = busId;
	}
}