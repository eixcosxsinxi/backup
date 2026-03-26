package app;

import static org.junit.jupiter.api.Assertions.*;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.function.Executable;

public class GuessTest
{  
	/**
	 *test the getSecret method
	 */
	@Test
	public void test_get_secret() {
		var guess = new Guess();
		int secret = guess.getSecret();
		assertFalse(!(secret <= 10 && secret >= 0));
	}

	/**
	 * test the setSecret method
	 */
	@Test
	public void test_set_secret() {
		var guess = new Guess();
		int i = 1;

		guess.setSecret(i);
		assertEquals(i, 1);
	}

	/**
	 * test that the constructor picks a random number
	 */
	@Test
	public void test_constructor_random() {
		var guess = new Guess();

		assertTrue(guess.getSecret() <= 10 && guess.getSecret() >= 1);
	}

	/**
	 * test a constructor that sets secret to paramater value
	 */
	@Test
	public void test_constructor_parameter() {
		int num = 3;

		var guess = new Guess(num);
		assertEquals(num, guess.getSecret());
	}

	/**
	 * test for IllegalArgumentException on lower bound
	 */
	@Test
	public void test_exception_lower() {
		Executable executable = () -> {
			var guess = new Guess();
			guess.setSecret(-1);
		};

		assertThrows(IllegalArgumentException.class, executable);
	}

	/**
	 * test for IllegalArgumentException on upper bound
	 */
	@Test
	public void test_exception_upper() {
		Executable executable = () -> {
			var guess = new Guess();
			guess.setSecret(11);
		};

		assertThrows(IllegalArgumentException.class, executable);
	}

	/**
	 * test the geedback method
	 */
	@Test
	public void test_feedback_correct() {
		var guess = new Guess(8);

		assertTrue(guess.checkGuess(guess.getSecret()).equals("That is the correct answer!"));
	}

	/**
	 * test the lower guess
	 */
	@Test
	public void test_feedback_lower() {
		var guess = new Guess(8);

		assertTrue(guess.checkGuess(6).equals("Your guess is lower than the secret."));
	}

	/**
	 * test the higher guess
	 */
	@Test
	public void test_feedback_highter() {
		var guess = new Guess(5);

		assertTrue(guess.checkGuess(8).equals("Your guess is higher than the secret"));
	}
}
