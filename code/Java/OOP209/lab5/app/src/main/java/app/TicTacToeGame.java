package app;

public class TicTacToeGame {
	
	public TicTacToeGame() {

	}

    private char[][] grid;

    private char currentPlayer = 'X';
    private char winner = ' ';

	// Getters and Setters
	public char[][] getGrid() {
		return this.grid;
	}
	public void setGrid(char[][] grid) {
		this.grid = grid;
	}

	public char getPlayer() {
		return this.currentPlayer;
	}
	public void setPlayer(char player) {
		this.currentPlayer = player;
	}

	public char getWinner() {
		return this.winner;
	}
	public void setWinner(char winner) {
		this.winner = winner;
	}

	public void processMove(int row, int col) {
        if (this.winner != ' ')
            return;

        if (this.grid[row][col] != ' ')
            return;

        this.grid[row][col] = this.currentPlayer;
        this.currentPlayer = (this.currentPlayer == 'X') ? 'O' : 'X';

		char winner = this.checkWinner();
		this.setWinner(winner);
    }

	public static boolean isEqualGrid(char[][] grid1, char[][] grid2) throws ArrayIndexOutOfBoundsException {
		for (int i = 0; i < grid1.length; i++) {
			for (int j = 0; j < grid1[i].length; j++) {
				if (grid1[i][j] != grid2[i][j]) {
					return false;
				}
			}
		}
		return true;
	}

	private char checkWinner() {
		for (int i = 0; i < 3; i++) {
			if (grid[i][0] == 'X' && grid[i][1] == 'X' && grid[i][2] == 'X') {
				return 'X';
			} else if (grid[0][i] == 'X' && grid[1][i] == 'X' && grid[2][i] == 'X') {
				return 'X';
			} else if (grid[0][i] == 'O' && grid[1][i] == 'O' && grid[2][i] == 'O') {
				return 'O';
			} else if (grid[i][0] == 'O' && grid[i][1] == 'O' && grid[i][2] == 'O') {
				return 'O';
			}
		}
		return ' ';
	}
}
