package app;

import java.lang.Math;

public class Guess {
    // Goals: 
    // * constructor that picks a random number [1, 10]
    // * constructor that sets the secret number to parameter value
    // * get/set methods for secret
    // * check method that provides String feedback on a guess
    // * set method for secret throws an IllegalArgumentException if the secret is < 1 or > 10

	private int secret;

	final int MIN = 0;
	final int MAX = 10;

	public Guess() {
		int num = MIN + (int)(Math.random() * (MAX - MIN + 1));

		this.setSecret();
	}

	public Guess(int num) {
		this.setSecret(num);
	}

	public int getSecret() {
		return this.secret;
	}

	public void setSecret() {
		int num = MIN + (int)(Math.random() * (MAX - MIN + 1));
		this.setSecret(num);
	}

	public void setSecret(int secret) {
		if (secret >= 1 && secret <= 10) {
			this.secret = secret;
		} else {
			throw new IllegalArgumentException("Out of bounds!");
		}
	}

	public String checkGuess(int check) {
		if (this.getSecret() == check) {
			return "That is the correct answer!";
		} else if (check < this.getSecret()) {
			return "Your guess is lower than the secret.";
		} else {
			return "Your guess is higher than the secret";
		}
	}
}
