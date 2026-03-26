package app;

/**
 * Student
 */
public class Student {

	private String name; // TextBox
	private String email; // will generate with first initial, 4 letters of last name, and number in directory
	private String room; // TextBox
	private String major; // TextBox
	private int year; // slider
	private int b_day; // date-picker
	private boolean townie; // checkbox

	public Student(String name, String email, String room, String major, int year, int b_day, boolean townie) {
		setName(name);
		setEmail(email);
		setRoom(room);
		setMajor(major);
		setYear(year);
		setBDay(b_day);
		setTownie(townie);
	}
	public Student() {
		this("", "", "", "", 0, 0, false);
	}

	public void setName(String name) {
		this.name = name;
	}
	public void setEmail(String email) {
		this.email = genEmail();
	}
	public void setRoom(String room) {
		this.room = room;
	}
	public void setMajor(String major) {
		this.major = major;
	}
	public void setYear(int year) {
		this.year = year;
	}
	public void setBDay(int b_day) {
		this.b_day = b_day;
	}
	public void setTownie(boolean townie) {
		this.townie = townie;
	}

	public String getName() {
		return this.name;
	}
	public String getEmail() {
		return this.email;
	}
	public String getRoom() {
		return this.room;
	}
	public String getMajor() {
		return this.major;
	}
	public int getYear() {
		return this.year;
	}
	public int getBDay() {
		return this.b_day;
	}
	public boolean getTownie() {
		return this.townie;
	}

	private String genEmail() {
		String email = "";
		if (getName().length() != 0) {
			email += getName().substring(0,3).toLowerCase();
			email += "@students.bju.edu";
		}

		return email;
	}
}
