public class Piece
{
	private int size;
	private String name;
	private int[] startCoord;
	private int direction;
	private boolean isSunk;

	/* Constructers */
	public Piece(int size, String name, int[] startCoord, int direction, boolean isSunk)
	{
		this.size = size;
		this.name = name;
		this.startCoord = startCoord;
		this.direction = direction; // 0 is UP, 1 is RIGHT, 2 is DOWN, 3 is LEFT
		this.isSunk = isSunk;
	}
	public Piece(int size, String name, int[] startCoord, int direction)
	{
		this(size, name, startCoord, direction, false);
	}
	public Piece(int size, String name, int[] startCoord)
	{
		this(size, name, startCoord, 0);
	}
	public Piece(int size, String name)
	{
		this(size, name, {0, 0});
	}
	public Piece(int size)
	{
		this(size, "");
	}
	public Piece()
	{
		this(0);
	}

	/* Setters and Getters */
	public void setSize(int size)
	{
		this.size = size;
	}
	public void setName(String name)
	{
		this.name = name;
	}
	public void setCoord(int[] startCoord)
	{
		this.startCoord = startCoord;
	}
	public void setDirection(int direction)
	{
		this.direction = direction;
	}
	public void setIsSunk(boolean isSunk)
	{
		this.isSunk = isSunk;
	}

	public int getSize()
	{
		return this.size;
	}
	public String getName()
	{
		return this.name;
	}
	public int[] getCoord()
	{
		return this.startCoord;
	}
	public int getDirection()
	{
		return this.direction;
	}
	public boolean getIsSunk()
	{
		return this.isSunk;
	}
}
