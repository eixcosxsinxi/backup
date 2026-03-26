package app;

public class Student {

	private double gpa;
	private String name;

	public Student(double gpa, String name) {
		setGpa(gpa);
		setName(name);
	}

	public double getGpa() {
		return this.gpa;
	}
	public String getName() {
		return this.name;
	}

	public void setGpa(double gpa) {
		if (gpa < 0.0 || gpa > 4.0)
			throw new IllegalArgumentException("Invalid GPA.");
		this.gpa = gpa;
	}
	public void setName(String name) {
		if (name == null || name.equals(""))
			throw new IllegalArgumentException("Missing Name.");
		else if (name.equals("Avery"))
			throw new IllegalArgumentException("Bad Name.");
		this.name = name;
	}

	public String extractLetters() {
		String chars = "";

		for (int i = 0; i < this.name.length(); i++) {
			if (Character.isLetter(this.name.charAt(i)))
				chars += this.name.charAt(i);
		}
		return chars;
	}
	public static int[] toArray() {
		return new int[0];
	}
}
