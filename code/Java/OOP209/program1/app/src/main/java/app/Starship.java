package app;

import java.util.ArrayList;
import java.util.Collections;

public class Starship {
	// fields
	private double warp;
	private boolean cloak;
	private int shields;
	private ArrayList<String> crew;

	// constructors
	public Starship() {
		this.setWarp(1.0);
		this.setCloak(false);
		this.setShields(0);
		this.setCrew("kirk,spock");
	}

	// methods
	// getters
	public double getWarp() {
		return this.warp;
	}

	public boolean isCloak() {
		return this.cloak;
	}

	public int getShields() {
		return this.shields;
	}

	public ArrayList<String> getCrew() {
		return this.crew;
	}

	// setters
	public void setWarp(double warp) {
		if (warp < 0.0) {
			throw new IllegalArgumentException("Can't have negative warp.");
		} else if (warp > 15.0) {
			throw new IllegalArgumentException("Can't have warp over 15.0.");
		} else {
			this.warp = warp;
		}
	}

	public void setCloak(boolean cloak) {
		this.cloak = cloak;
	}

	public void setShields(int shields) {
		if (shields < 0) {
			throw new IllegalArgumentException("Can't have negative shields.");
		} else if (shields > 9) {
			throw new IllegalArgumentException("Can't have more than 9 shields.");
		} else {
			this.shields = shields;
		}
	}

	public void setCrew(String list) {
		crew = new ArrayList<String>();
		int pos = 0;

		for (int i = 0; i < list.length(); i++) {
			if (list.substring(i, i+1).equals(",")) {
				crew.add(list.substring(pos, i));
				i++;
				pos = i;
			}
		}
		crew.add(list.substring(pos, list.length()));
	}

	// these methods help with setting starship using args
	private void warpFromArgs(String[] args, int i) {
		if (args.length == i + 1) {
			throw new IllegalArgumentException("No value found for warp.");
		} else {
			this.setWarp(Double.parseDouble(args[i+1]));
		}
	}

	private void cloakFromArgs(String[] args, int i) {
		this.setCloak(true);
	}

	private void shieldFromArgs(String[] args, int i) {
		if (args.length == i + 1) {
			throw new IllegalArgumentException("No value for shield.");
		} else {
			try {
				this.setShields(Integer.parseInt(args[i+1]));
			} catch (NumberFormatException ex) {
				throw new IllegalArgumentException("Not a valid value for shield.");
			}
		}
	}

	private boolean checkCrew(String crew) {
		int pos = 0;
		String name;
		for (int i = 0; i < crew.length(); i++) {
			if (crew.substring(i,i+1).equals(",")) {
				name = crew.substring(pos, i);
				if (!name.equals("kirk") && !name.equals("spock") && !name.equals("mccoy") && !name.equals("uhura") && !name.equals("scotty") && !name.equals("chekov")) {
					return true;
				} else {
					i++;
					pos = i;
				}
			}
		}
		name = crew.substring(pos, crew.length());
		if (!(name.equals("kirk") || name.equals("spock") || name.equals("mccoy") || name.equals("uhura") || name.equals("scotty") || name.equals("chekov"))) {
			return true;
		}
		return false;
	}

	private void crewFromArgs(String[] args, int i) {
		if (args.length == i + 1) {
			throw new IllegalArgumentException("No value for crew member.");
		} else if (checkCrew(args[i+1])) {
			throw new IllegalArgumentException("Unrecognized crew member.");
		} else {
			this.setCrew(args[i+1]);
		}
		Collections.sort(this.crew);
	}

	// this method should take arguments and set all the values from args
	public static Starship fromArgs(String[] args) {
		var ship = new Starship();
		for (int i = 0; i < args.length; i++) {
			// if (i != args.length - 1) {
			if (args[i].equals("--warp")) {
				ship.warpFromArgs(args, i);
				i++;
			} else if (args[i].equals("--cloak")) {
				ship.cloakFromArgs(args, i);
			} else if (args[i].equals("--shields")) {
				ship.shieldFromArgs(args, i);
				i++;
			} else if (args[i].equals("--crew")) {
				ship.crewFromArgs(args, i);
				i++;
			} else {
				throw new IllegalArgumentException(args[i] + " is not valid");
			}
		}
		return ship;
	}
}
