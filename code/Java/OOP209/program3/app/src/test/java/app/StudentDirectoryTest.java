package app;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

public class StudentDirectoryTest {
	@Test
	public void testInstance() {
		StudentDirectory.reset();
		var instance = StudentDirectory.getInstance();
		assertTrue(instance.students.size() == 3);
		StudentDirectory.reset();
	}

	@Test
	public void testNonNullInstance() {
		StudentDirectory.reset();
		var instance1 = StudentDirectory.getInstance();
		instance1.add(new Student());
		instance1.add(new Student());
		var instance2 = StudentDirectory.getInstance();

		assertTrue(instance2.students.size() == 5);
		assertTrue(instance1.students.size() == 5);
		StudentDirectory.reset();
	}

	@Test
	public void testNext() {
		StudentDirectory.reset();
		var instance = StudentDirectory.getInstance();
		instance.next();
		assertTrue(instance.getWhichStudent() == 2);
		StudentDirectory.reset();
	}

	@Test
	public void testPrev() {
		StudentDirectory.reset();
		var instance = StudentDirectory.getInstance();
		instance.next();
		instance.next();
		instance.prev();
		assertTrue(instance.getWhichStudent() == 2);
		StudentDirectory.reset();
	}

	@Test
	public void testAdd() {
		StudentDirectory.reset();
		var instance = StudentDirectory.getInstance();
		instance.add(new Student());
		assertTrue(instance.students.size() == 4);
		StudentDirectory.reset();
	}

	@Test
	public void testUpdate() {
		StudentDirectory.reset();
		var instance = StudentDirectory.getInstance();
		instance.next();
		instance.update(new Student("bob", "bob@gmail.com", "B209", "CpS", 2, 3, false));
		assertTrue(instance.students.get(1).getName().equals("bob"));
		StudentDirectory.reset();
	}

	@Test
	public void testRemove() {
		StudentDirectory.reset();
		var instance = StudentDirectory.getInstance();
		instance.remove();
		assertTrue(instance.students.size() == 2);
		StudentDirectory.reset();
	}
}
