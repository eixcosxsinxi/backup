package app;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

import org.checkerframework.checker.units.qual.s;

public class TicTacToeGameTest {

	// Getters and Setters tests
	@Test
	public void testGetGrid() {
		var model = new TicTacToeGame();

		var modelGrid = model.getGrid();
		char[][] realGrid = {{0}};

		// assertTrue(modelGrid.equals(realGrid));
		assertTrue(modelGrid == null);
	}
	@Test
	public void testSetGrid() {
		var model = new TicTacToeGame();

		char[][] grid = {{'a'}};
		model.setGrid(grid);

		assertTrue(model.getGrid().equals(grid));
	}
	@Test
	public void testGetPlayer() {
		var model = new TicTacToeGame();

		assertTrue(model.getPlayer() == 'X');
	}
	@Test
	public void testSetPlayer() {
		var model = new TicTacToeGame();

		var player = 'O';
		model.setPlayer(player);

		assertTrue(model.getPlayer() == 'O');
	}
	@Test
	public void testGetWinner() {
		var model = new TicTacToeGame();

		var winner = ' ';

		assertTrue(model.getWinner() == winner);
	}
	@Test
	public void testSetWinner() {
		var model = new TicTacToeGame();

		var winner = 'X';
		model.setWinner(winner);

		assertTrue(model.getWinner() == winner);
	}
	@Test
	public void testProcessMoveOnX_Win() {
		var grid = new char[][] {
			{ ' ', 'X', 'O' },
			{ ' ', ' ', 'O' },
			{ 'X', 'O', 'X' },
		};

		var model = new TicTacToeGame();
		model.setPlayer('X');
		model.setGrid( new char[][] {
			{ ' ', 'X', 'O' },
			{ ' ', ' ', 'O' },
			{ 'X', 'O', 'X' },
		});

		model.setWinner('X');

		model.processMove(0, 0);

		assertTrue(TicTacToeGame.isEqualGrid(grid, model.getGrid()));
	}
	@Test
	public void testProcessMoveOnO_Win() {
		var grid = new char[][] {
			{ ' ', 'X', 'O' },
			{ ' ', ' ', 'O' },
			{ 'X', 'O', 'X' },
		};

		var model = new TicTacToeGame();
		model.setPlayer('O');
		model.setGrid( new char[][] {
			{ ' ', 'X', 'O' },
			{ ' ', ' ', 'O' },
			{ 'X', 'O', 'X' },
		});

		model.setWinner('O');

		model.processMove(0, 0);

		assertTrue(TicTacToeGame.isEqualGrid(grid, model.getGrid()));
	}
	@Test
	public void testProcessMoveOnCantMoveX() {
		var grid = new char[][] {
			{ ' ', 'X', 'O' },
			{ ' ', ' ', 'O' },
			{ 'X', 'O', 'X' },
		};

		var model = new TicTacToeGame();
		model.setPlayer('X');
		model.setGrid( new char[][] {
			{ ' ', 'X', 'O' },
			{ ' ', ' ', 'O' },
			{ 'X', 'O', 'X' },
		});

		model.setWinner(' ');

		model.processMove(0, 1);

		assertTrue(TicTacToeGame.isEqualGrid(grid, model.getGrid()));
	}
	@Test
	public void testProcessMoveOnCantMoveO() {
		var grid = new char[][] {
			{ ' ', 'X', 'O' },
			{ ' ', ' ', 'O' },
			{ 'X', 'O', 'X' },
		};

		var model = new TicTacToeGame();
		model.setPlayer('X');
		model.setGrid( new char[][] {
			{ ' ', 'X', 'O' },
			{ ' ', ' ', 'O' },
			{ 'X', 'O', 'X' },
		});

		model.setWinner(' ');

		model.processMove(2, 1);

		assertTrue(TicTacToeGame.isEqualGrid(grid, model.getGrid()));
	}
	@Test
	public void testProcessMoveX() {
		var grid = new char[][] {
			{ 'X', 'X', 'O' },
			{ ' ', ' ', 'O' },
			{ 'X', 'O', 'X' },
		};

		var model = new TicTacToeGame();
		model.setPlayer('X');
		model.setGrid( new char[][] {
			{ ' ', 'X', 'O' },
			{ ' ', ' ', 'O' },
			{ 'X', 'O', 'X' },
		});

		model.setWinner(' ');

		model.processMove(0, 0);

		assertTrue(TicTacToeGame.isEqualGrid(grid, model.getGrid()));
	}
	@Test
	public void testProcessMoveO() {
		var grid = new char[][] {
			{ 'O', 'X', 'O' },
			{ ' ', ' ', 'O' },
			{ 'X', 'O', 'X' },
		};

		var model = new TicTacToeGame();
		model.setPlayer('O');
		model.setGrid( new char[][] {
			{ ' ', 'X', 'O' },
			{ ' ', ' ', 'O' },
			{ 'X', 'O', 'X' },
		});

		model.setWinner(' ');

		model.processMove(0, 0);

		assertTrue(TicTacToeGame.isEqualGrid(grid, model.getGrid()));
	}
	@Test
	public void testProcessMoveX_Win() {
		var grid = new char[][] {
			{ 'X', 'X', 'X' },
			{ ' ', ' ', 'O' },
			{ 'X', 'O', 'X' },
		};

		var model = new TicTacToeGame();
		model.setPlayer('X');
		model.setGrid( new char[][] {
			{ ' ', 'X', 'X' },
			{ ' ', ' ', 'O' },
			{ 'X', 'O', 'X' },
		});

		model.setWinner(' ');

		model.processMove(0, 0);

		assertTrue(TicTacToeGame.isEqualGrid(grid, model.getGrid()));
		assertTrue(model.getWinner() == 'X');
	}
	@Test
	public void testProcessMoveX_Lose1() {
		var grid = new char[][] {
			{ 'O', 'X', 'X' },
			{ ' ', ' ', 'O' },
			{ 'X', 'O', 'X' },
		};

		var model = new TicTacToeGame();
		model.setPlayer('O');
		model.setGrid( new char[][] {
			{ ' ', 'X', 'X' },
			{ ' ', ' ', 'O' },
			{ 'X', 'O', 'X' },
		});

		model.setWinner(' ');

		model.processMove(0, 0);

		assertTrue(TicTacToeGame.isEqualGrid(grid, model.getGrid()));
		assertTrue(model.getWinner() == ' ');
	}
	@Test
	public void testProcessMoveX_Lose2() {
		var grid = new char[][] {
			{ 'X', 'O', 'X' },
			{ ' ', ' ', 'O' },
			{ 'X', 'O', 'X' },
		};

		var model = new TicTacToeGame();
		model.setPlayer('O');
		model.setGrid( new char[][] {
			{ 'X', ' ', 'X' },
			{ ' ', ' ', 'O' },
			{ 'X', 'O', 'X' },
		});

		model.setWinner(' ');

		model.processMove(0, 1);

		assertTrue(TicTacToeGame.isEqualGrid(grid, model.getGrid()));
		assertTrue(model.getWinner() == ' ');
	}
	@Test
	public void testProcessMoveX_Lose3() {
		var grid = new char[][] {
			{ 'X', 'X', 'O' },
			{ ' ', ' ', 'O' },
			{ 'X', 'O', 'X' },
		};

		var model = new TicTacToeGame();
		model.setPlayer('O');
		model.setGrid( new char[][] {
			{ 'X', 'X', ' ' },
			{ ' ', ' ', 'O' },
			{ 'X', 'O', 'X' },
		});

		model.setWinner(' ');

		model.processMove(0, 2);

		assertTrue(TicTacToeGame.isEqualGrid(grid, model.getGrid()));
		assertTrue(model.getWinner() == ' ');
	}
	@Test
	public void testProcessMoveX_Lose4() {
		var grid = new char[][] {
			{ 'X', 'O', 'O' },
			{ 'O', ' ', 'O' },
			{ 'X', 'O', 'X' },
		};

		var model = new TicTacToeGame();
		model.setPlayer('O');
		model.setGrid( new char[][] {
			{ 'X', 'O', 'O' },
			{ ' ', ' ', 'O' },
			{ 'X', 'O', 'X' },
		});

		model.setWinner(' ');

		model.processMove(1, 0);

		assertTrue(TicTacToeGame.isEqualGrid(grid, model.getGrid()));
		assertTrue(model.getWinner() == ' ');
	}
	@Test
	public void testProcessMoveX_Lose7() {
		var grid = new char[][] {
			{ 'X', 'O', 'O' },
			{ 'X', ' ', 'O' },
			{ 'O', 'O', 'X' },
		};

		var model = new TicTacToeGame();
		model.setPlayer('O');
		model.setGrid( new char[][] {
			{ 'X', 'O', 'O' },
			{ 'X', ' ', 'O' },
			{ ' ', 'O', 'X' },
		});

		model.setWinner(' ');

		model.processMove(2, 0);

		assertTrue(TicTacToeGame.isEqualGrid(grid, model.getGrid()));
		assertTrue(model.getWinner() == ' ');
	}
	@Test
	public void testProcessMoveXWin() {
		var grid = new char[][] {
			{ 'X', 'O', 'O' },
			{ 'X', ' ', 'O' },
			{ 'X', 'O', 'X' },
		};

		var model = new TicTacToeGame();
		model.setPlayer('X');
		model.setGrid( new char[][] {
			{ 'X', 'O', 'O' },
			{ 'X', ' ', 'O' },
			{ ' ', 'O', 'X' },
		});

		model.setWinner(' ');

		model.processMove(2, 0);

		assertTrue(TicTacToeGame.isEqualGrid(grid, model.getGrid()));
		assertTrue(model.getWinner() == 'X');
	}
	@Test
	public void testProcessMoveOWinHorozontally() {
		var grid = new char[][] {
			{ 'O', 'O', 'O' },
			{ 'X', ' ', 'O' },
			{ 'X', 'O', 'X' },
		};

		var model = new TicTacToeGame();
		model.setPlayer('O');
		model.setGrid( new char[][] {
			{ ' ', 'O', 'O' },
			{ 'X', ' ', 'O' },
			{ 'X', 'O', 'X' },
		});

		model.setWinner(' ');

		model.processMove(0, 0);

		assertTrue(TicTacToeGame.isEqualGrid(grid, model.getGrid()));
		assertTrue(model.getWinner() == 'O');
	}
	@Test
	public void testProcessMoveOWinVertically() {
		var grid = new char[][] {
			{ 'O', 'X', 'X' },
			{ 'O', 'X', 'O' },
			{ 'O', 'O', 'X' },
		};

		var model = new TicTacToeGame();
		model.setPlayer('O');
		model.setGrid( new char[][] {
			{ ' ', 'X', 'X' },
			{ 'O', 'X', 'O' },
			{ 'O', 'O', 'X' },
		});

		model.setWinner(' ');

		model.processMove(0, 0);

		assertTrue(TicTacToeGame.isEqualGrid(grid, model.getGrid()));
		assertTrue(model.getWinner() == 'O');
	}
	@Test
	public void testIsEqualFalse() {
		char[][] grid1 = new char[][] {
			{ 'a', 'b' },
			{ 'c', 'd' },
		};

		char[][] grid2 = new char[][] {
			{ 'w', 'x' },
			{ 'y', 'z' },
		};

		assertFalse(TicTacToeGame.isEqualGrid(grid1, grid2));
	}
}
