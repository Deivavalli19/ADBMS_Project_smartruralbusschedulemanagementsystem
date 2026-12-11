package srbsms;

public class Conductor {
	private int conductorId;
	private String conductorName;
	private int age;
	private String phoneNumber;
	private double salary;
	private int busId;

	public Conductor() {
	}

	public Conductor(int conductorId, String conductorName, int age, String phoneNumber, double salary, int busId) {
		this.conductorId = conductorId;
		this.conductorName = conductorName;
		this.age = age;
		this.phoneNumber = phoneNumber;
		this.salary = salary;
		this.busId = busId;
	}

	public int getConductorId() {
		return conductorId;
	}

	public void setConductorId(int conductorId) {
		this.conductorId = conductorId;
	}

	public String getConductorName() {
		return conductorName;
	}

	public void setConductorName(String conductorName) {
		this.conductorName = conductorName;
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