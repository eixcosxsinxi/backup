package app;

import java.util.ArrayList;

/**
 * StudentDirectory
 */
public class StudentDirectory{

	ArrayList<Student> students = new ArrayList<>();
	private int whichStudent;

	private StudentDirectory(int n) {
		for (int i = 0; i < n; i++)
			students.add(new Student());
		this.whichStudent = 1;
	}

	private StudentDirectory() {
		this(3);
	}

	private static StudentDirectory instance = null;

	public static StudentDirectory getInstance() {
		if (instance == null)
			instance = new StudentDirectory();
		return instance;
	}

	public int getWhichStudent() {
		return this.whichStudent;
	}

	public static void reset() {
		instance = null;
	}
	
	public void next() {
		instance.whichStudent++;
	}

	public void prev() {
		instance.whichStudent--;
	}

	public void add(Student student) {
		instance.students.add(student);
		instance.whichStudent = instance.students.size();
	}

	public void remove() {
		instance.students.remove(whichStudent - 1);
		if (instance.getWhichStudent() != 1)
			prev();
	}

	public void update(Student student) {
		int index = instance.whichStudent - 1;
		instance.students.remove(index);
		instance.students.add(index, student);
		this.whichStudent = index + 1;
	}

	public void save() {
		// do stuff
	}
}
