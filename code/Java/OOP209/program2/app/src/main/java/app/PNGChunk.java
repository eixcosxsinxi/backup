package app;

public class PNGChunk {
    private int chunkLength;
    private String chunkType;
    private byte[] chunkData;
    private int crc;
	private int start;

    /*
     * Constructors
    */
    public PNGChunk(int ChunkLength, String chunkType, byte[] chunkData, int crc, int start)
    {
        this.setChunkLength(ChunkLength);
        this.setChunkType(chunkType);
        this.setChunkData(chunkData);
        this.setCRC(crc);
		this.setStart(start);
    }
    public PNGChunk() {
        this(0, "", new byte[0], 0, 0);
    }

    /*
     * Getters and Setters
    */
	public void setStart(int start) {
		this.start = start;
	}
    public void setChunkLength(int chunkLength) {
        this.chunkLength = chunkLength;
    }
    public void setChunkType(String chunkType) {
        this.chunkType = chunkType;
    }
    public void setChunkData(byte[] chunkData) {
        this.chunkData = chunkData;
    }
    public void setCRC(int crc) {
        this.crc = crc;
    }
	public int getChunkLength() {
		return this.chunkLength;
	}
	public String getChunkType() {
		return this.chunkType;
	}
	public byte[] getChunkData() {
		return this.chunkData;
	}
	public int getCRC() {
		return this.crc;
	}
	public int getStart() {
		return this.start;
	}
}
