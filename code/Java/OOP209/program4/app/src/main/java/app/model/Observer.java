package app.model;

public interface Observer {
	void displayTurn(int turn);
	void displayGrid(int[][] grid1, int[][] grid2); // player grid then computer grid
	void winGame(boolean won);
}
