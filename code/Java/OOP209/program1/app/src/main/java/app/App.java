package app;

import java.io.*;

public class App {
    public static void main(String[] args) {
		Starship ship;
		try {
			ship = Starship.fromArgs(args);
			printShields(ship);
			printWarp(ship);
			printCloak(ship);
			printCrew(ship);
		} catch (IllegalArgumentException ex) {
			if (ex.getMessage().equals("Can't have negative warp.")) {
				System.err.println("Can't have negative warp.");
			} else if (ex.getMessage().equals("Can't have warp over 15.0.")) {
				System.err.println("Can't have warp over 15.0.");
			} else if (ex.getMessage().equals("Can't have negative shields.")) {
				System.err.println("Can't have negative shields.");
			} else if (ex.getMessage().equals("Can't have more than 9 shields.")) {
				System.err.println("Can't have more than 9 shields.");
			} else if (ex.getMessage().equals("No value found for warp.")) {
				System.err.println("No value found for warp.");
			} else if (ex.getMessage().equals("No value for shield.")) {
				System.err.println("No value for shield.");
			} else if (ex.getMessage().equals("Not a valid value for shield.")) {
				System.err.println("Not a valid value for shield.");
			} else if (ex.getMessage().equals("No value for crew member.")) {
				System.err.println("No value for crew member.");
			} else {
				System.err.println("Unrecognized crew member.");
			}
			ship = new Starship();
			printShields(ship);
			printWarp(ship);
			printCloak(ship);
			printCrew(ship);
		}
    }

	public static void printCrew(Starship ship) {
		System.out.println("Bridge Crew:");
		for (int i = 0; i < ship.getCrew().size(); i++) {
			System.out.println("* " + ship.getCrew().get(i));
		}
	}

	public static void printCloak(Starship ship) {
		System.out.print("Cloak:\t[");
		if (ship.isCloak()) {
			System.out.println("Engaged]");
		} else {
			System.out.println("Disengaged]");
		}
	}

	public static void printWarp(Starship ship) {
		System.out.println("Warp:\t[" + ship.getWarp() + "]");
	}

	public static void printShields(Starship ship) {
        System.out.print("Shields:\t[");
		for (int i = 0; i < ship.getShields(); i++) {
			System.out.print("X");
		}
		for (int j = 0; j < 9 - ship.getShields(); j++) {
			System.out.print("-");
		}
		System.out.println("]");
	}
}
