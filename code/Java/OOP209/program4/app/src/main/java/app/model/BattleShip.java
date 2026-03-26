package app.model;

import javafx.animation.KeyFrame;
import javafx.animation.Timeline;
import javafx.util.Duration;

/**
 * BattleShip
 */
public class BattleShip {

	final int WATER = 0;
	final int MISS = 1;
	final int HIT = 2;
	final int LEFT = 3;
	final int BOTTOM = 4;
	final int RIGHT = 5;
	final int TOP = 6;
	final int HOR = 7;
	final int VERT = 8;
	final int LEFT_HIT = 9;
	final int BOTTOM_HIT = 10;
	final int RIGHT_HIT = 11;
	final int TOP_HIT = 12;
	final int HOR_HIT = 13;
	final int VERT_HIT = 14;

	final int COMPUTER = 0;
	final int PLAYER = 1;
	final int MAX_LEN = 3;
	final int MIN_LEN = 2;

	private boolean firstTurn;
	private boolean cheatMode;
	public boolean inGame = false;
	private int turn;

	private int[][] playerGrid;
	private int[][] computerGrid;

	private Observer observer;

	public String buttonClick;

	public void setObserver(Observer obs) {
		observer = obs;
	}
	public BattleShip(boolean cheatMode, int rows, int cols) {
		setCheatMode(cheatMode);
		this.playerGrid = new int[rows][cols];
		this.computerGrid = new int[rows][cols];
		for (int i = 0; i < playerGrid.length; i++) {
			for (int j = 0; j < playerGrid[0].length; j++) {
				playerGrid[i][j] = 0;
				computerGrid[i][j] = 0;
			}
		}
	}
	public void startGame(int turn) {
		this.turn = turn;
		this.firstTurn = true;
		setPlayerBoard();
		setComputerBoard();
		// playGame();
	}
	@SuppressWarnings("unchecked")
	public <T> boolean isOneOf(T obj, T... choices) {
		for (T choice : choices) {
			if (choice.equals(obj))
				return true;
		}
		return false;
	}
	public boolean collision(int startX, int startY, int len, int horizontal, boolean player) {
		/*
		 * BUG: there is a bug here somewhere creating an
		 * infinite while loop. Somehow it gets in a loop of checking
		 * for collisions and this method must be returning true recursively
		 * */

		// TODO: fix this bug so I can have collision logic again

		// int[][] grid;
		// if (player)
		// 	grid = playerGrid;
		// else
		// 	grid = computerGrid;
		//
		// if (horizontal == 1) {
		// 	for (int i = 0; i < len; i++) {
		// 		if (isOneOf(grid[startY][startX+i], TOP, BOTTOM, LEFT, RIGHT, HOR, VERT))
		// 			return true;
		// 	}
		// } else {
		// 	for (int i = 0; i < len; i++) {
		// 		if (isOneOf(grid[startY+i][startX], TOP, BOTTOM, LEFT, RIGHT, HOR, VERT))
		// 			return true;
		// 	}
		// }

		return false;
	}
	public void setComputerBoard() {
		int[] cShips = new int[3];
		cShips[0] = 0;
		cShips[1] = 2;
		cShips[2] = 1;

		int num_of_c_ships = 0;

		for (int i = 0; i < cShips.length; i++) {
			num_of_c_ships += cShips[i];
		}

		while (num_of_c_ships != 0) {
			int Horizontal = randomNum(0, 1);
			int len = randomNum(MIN_LEN, MAX_LEN);

			if (cShips[len-1] == 0)
				continue;
			else
				cShips[len-1]--;

			if (Horizontal == 1) {
				int startX = randomNum(0, computerGrid.length - len);
				int startY = randomNum(0, computerGrid.length - 1);
				boolean collision = collision(startX, startY, len, Horizontal, false);

				if (collision)
					continue;
				else {
					computerGrid[startY][startX] = LEFT;
					for (int j = startX+1; j < startX+len-1; j++) {
						computerGrid[startY][j] = HOR;
					}
					computerGrid[startY][startX+len-1] = RIGHT;
				}
			}
			if (Horizontal == 0) {
				int startX = randomNum(0, computerGrid.length - 1);
				int startY = randomNum(0, computerGrid.length - len);
				boolean collision = collision(startX, startY, len, Horizontal, false);

				if (collision)
					continue;
				else {
					computerGrid[startY][startX] = TOP;
					for (int j = startY+1; j < startY+len-1; j++) {
						computerGrid[j][startX] = VERT;
					}
					computerGrid[startY+len-1][startX] = BOTTOM;
				}
			}
			num_of_c_ships = 0;
			for (int i = 0; i < cShips.length; i++) {
				num_of_c_ships += cShips[i];
			}
		}
	}
	public void setPlayerBoard() {
		int[] pShips = new int[3];
		pShips[0] = 0;
		pShips[1] = 2;
		pShips[2] = 1;

		int num_of_p_ships = 0;

		for (int i = 0; i < pShips.length; i++) {
			num_of_p_ships += pShips[i];
		}

		while (num_of_p_ships != 0) {
			int Horizontal = randomNum(0, 1);
			int len = randomNum(MIN_LEN, MAX_LEN);

			if (pShips[len-1] == 0)
				continue;
			else
				pShips[len-1]--;

			if (Horizontal == 1) {
				int startX = randomNum(0, playerGrid.length - len);
				int startY = randomNum(0, playerGrid.length - 1);
				boolean collision = collision(startX, startY, len, Horizontal, true);

				if (collision)
					continue;
				else {
					playerGrid[startY][startX] = LEFT;
					for (int j = startX+1; j < startX+len-1; j++) {
						playerGrid[startY][j] = HOR;
					}
					playerGrid[startY][startX+len-1] = RIGHT;
				}
			}
			if (Horizontal == 0) {
				int startX = randomNum(0, playerGrid.length - 1);
				int startY = randomNum(0, playerGrid.length - len);
				boolean collision = collision(startX, startY, len, Horizontal, true);

				if (collision)
					continue;
				else {
					playerGrid[startY][startX] = TOP;
					for (int j = startY+1; j < startY+len-1; j++) {
						playerGrid[j][startX] = VERT;
					}
					playerGrid[startY+len-1][startX] = BOTTOM;
				}
			}
			num_of_p_ships = 0;
			for (int i = 0; i < pShips.length; i++) {
				num_of_p_ships += pShips[i];
			}
		}
	}
	public void changeTurn() {
		if (turn == COMPUTER)
			turn = PLAYER;
		else if (turn == PLAYER)
			turn = COMPUTER;
		else
			turn = turn;
		observer.displayTurn(turn);
		observer.displayGrid(playerGrid, computerGrid);
	}
	public void playTurn() {
		if (turn == COMPUTER) {
			var keyframe = new KeyFrame(Duration.millis(10000), e -> {
				observer.displayGrid(playerGrid, computerGrid);
			});
			var timer = new Timeline(keyframe);
			timer.play();

			playComputerTurn();
			observer.winGame(hasWon(COMPUTER));

			playPlayerTurn();
			observer.winGame(hasWon(PLAYER));
		} else if (turn == PLAYER) {
			playPlayerTurn();
			observer.winGame(hasWon(PLAYER));

			var keyframe = new KeyFrame(Duration.millis(10000), e -> {
				observer.displayGrid(playerGrid, computerGrid);
			});
			var timer = new Timeline(keyframe);
			timer.play();

			playComputerTurn();
			observer.winGame(hasWon(COMPUTER));
		}
	}
	public boolean hasWon(int turn) {
		int[][] grid;
		if (this.turn == turn)
			grid = playerGrid;
		else
			grid = computerGrid;
		
		for (int row = 0; row < grid.length; row++) {
			for (int col = 0; col < grid[row].length; col++) {
				if (isOneOf(grid[row][col], TOP, BOTTOM, LEFT, RIGHT, HOR, VERT))
					return false;
			}
		}

		return true;
	}
	public void playPlayerTurn() {
		int[] click = parseClick(this.buttonClick);
		if (click[0] == COMPUTER) {

			int gridVal = computerGrid[click[1]][click[2]];

			switch (gridVal) {
				case LEFT -> computerGrid[click[1]][click[2]] = LEFT_HIT;
				case HOR -> computerGrid[click[1]][click[2]] = HOR_HIT;
				case RIGHT -> computerGrid[click[1]][click[2]] = RIGHT_HIT;
				case LEFT_HIT -> computerGrid[click[1]][click[2]] = LEFT_HIT;
				case HOR_HIT -> computerGrid[click[1]][click[2]] = HOR_HIT;
				case RIGHT_HIT -> computerGrid[click[1]][click[2]] = RIGHT_HIT;
				case TOP -> computerGrid[click[1]][click[2]] = TOP_HIT;
				case BOTTOM -> computerGrid[click[1]][click[2]] = BOTTOM_HIT;
				case VERT -> computerGrid[click[1]][click[2]] = VERT_HIT;
				case TOP_HIT -> computerGrid[click[1]][click[2]] = TOP_HIT;
				case BOTTOM_HIT -> computerGrid[click[1]][click[2]] = BOTTOM_HIT;
				case VERT_HIT -> computerGrid[click[1]][click[2]] = VERT_HIT;

				default -> computerGrid[click[1]][click[2]] = MISS;
			}
		}
		observer.displayGrid(playerGrid, computerGrid);
	}
	public void playComputerTurn() {
		int x = randomNum(0, playerGrid[0].length-1);
		int y = randomNum(0, playerGrid.length-1);
		int gridVal = playerGrid[y][x];

		switch (gridVal) {
			case LEFT -> playerGrid[y][x] = LEFT_HIT;
			case HOR -> playerGrid[y][x] = HOR_HIT;
			case RIGHT -> playerGrid[y][x] = RIGHT_HIT;
			case LEFT_HIT -> playerGrid[y][x] = LEFT_HIT;
			case HOR_HIT -> playerGrid[y][x] = HOR_HIT;
			case RIGHT_HIT -> playerGrid[y][x] = RIGHT_HIT;
			case TOP -> playerGrid[y][x] = TOP_HIT;
			case BOTTOM -> playerGrid[y][x] = BOTTOM_HIT;
			case VERT -> playerGrid[y][x] = VERT_HIT;
			case TOP_HIT -> playerGrid[y][x] = TOP_HIT;
			case BOTTOM_HIT -> playerGrid[y][x] = BOTTOM_HIT;
			case VERT_HIT -> playerGrid[y][x] = VERT_HIT;

			default -> playerGrid[y][x] = MISS;
		}
		observer.displayGrid(playerGrid, computerGrid);
	}
	public int[] parseClick(String clickVal) {
		int[] parsed = new int[3];

		int indexA = 0;
		int indexB = 0;

		indexB = clickVal.indexOf('_', indexA);
		if (clickVal.toLowerCase().contains("computer"))
			parsed[0] = COMPUTER;
		else
			parsed[0] = PLAYER;

		indexA = indexB;
		indexB = clickVal.indexOf('_', indexA + 1);
		parsed[1] = Integer.parseInt(clickVal.substring(indexA + 1, indexB));

		parsed[2] = Integer.parseInt(clickVal.substring(indexB + 1, clickVal.length()));
		return parsed;
	}
	public int randomNum(int min, int max) {
        int randomNumber = (int)(Math.random() * (max - min + 1) + min); // Generates a random integer between 10 and 50 (inclusive)
		return randomNumber;
	}

	public boolean getCheatMode() {
		return this.cheatMode;
	}
	public void setCheatMode(boolean cheatMode) {
		this.cheatMode = cheatMode;
	}
	public int[][] getPlayerGrid() {
		return this.playerGrid;
	}
	public int getPlayerGrid(int row, int col) {
		return playerGrid[row][col];
	}
	public void setPlayerGrid(int row, int col, int val) {
		playerGrid[row][col] = val;
	}
	public int[][] getComputerGrid() {
		return this.computerGrid;
	}
	public int getComputerGrid(int row, int col) {
		return computerGrid[row][col];
	}
	public void setComputerGrid(int row, int col, int val) {
		computerGrid[row][col] = val;
	}
	public int getTurn() {
		return  this.turn;
	}
	public void setTurn(int turn) {
		this.turn = turn;
	}
}
