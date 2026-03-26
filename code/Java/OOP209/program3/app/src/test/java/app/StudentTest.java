package app;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

public class StudentTest {
	@Test
	public void testStudent() {
		var student = new Student();
		assertTrue(student.getName().equals(""));
		assertTrue(student.getEmail().equals(""));
		assertTrue(student.getRoom().equals(""));
		assertTrue(student.getMajor().equals(""));
		assertTrue(student.getYear() == 0);
		assertTrue(student.getBDay() == 0);
		assertFalse(student.getTownie());
	}
}
