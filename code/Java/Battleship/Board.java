public class Board
{
	private boolean isVisible;
	private Piece[] spots
	private String[10][10] board;

	private String[][] cleanBoard()
	{
		String[][] board;
		for (int i = 0; i < 10; i++)
		{
			for (int j = 0; i < 10; j++)
			{
				board[i][j] = " ";
			}
		}
		return board;
	}

	public Board()
	{
		this.spots = new Piece[];
		this.board = cleanBoard();
	}

	public Piece[] getSpots()
	{
		return this.spots;
	}

	public void setSpots()
	{
		Peice peice = new Peice();
	}

	public boolean getVisible()
	{
		return this.isVisible;
	}
}
