package app;

import java.io.*;
import java.nio.ByteBuffer;

import javax.xml.stream.FactoryConfigurationError;

public class PNGFileReader {
    private String filename;
    private byte[] chars;
	private int start;

    /*
     * Constructors
    */
    public PNGFileReader(String filename) {
        setFilename(filename);
    }

    /*
     * Getters and Setters
    */
    public void setFilename(String filename) {
        this.filename = filename;
    }

    /*
     * Helper Methods
    */
    public byte readByte() throws IOException {
        try (var reader = new FileInputStream(this.filename)) {
            byte[] oneByte = new byte[1];
            // return (byte) reader.read(oneByte);
            reader.read(oneByte);
            return oneByte[0];
        } 
    }
    public byte readNthByte(int n) throws IOException {
        try (var reader = new FileInputStream(this.filename)) {
            reader.skip(n);
            byte[] oneByte = new byte[1];
            // return (byte) reader.read(oneByte);
            if (reader.read(oneByte) == -1) {
				throw new EOFException("reader found no more bytes");
			}
            return oneByte[0];
        }
    }
    public byte[] readByteArray(int start, int length) throws IOException {
        try (var reader = new FileInputStream(this.filename)) {
            byte[] byteArray = new byte[length];
            for (int i = 0; i < length; i++) {
                byteArray[i] = readNthByte(i+start);
            }
            return byteArray;
        }
    }
	public PNGChunk readSignature() throws IOException {
		var signature = new PNGChunk();

		signature.setChunkLength(8);
		signature.setChunkType("Signature: PNG");
		try {
			signature.setChunkData(readByteArray(0, 8));
		} catch (IOException e) {
			throw e;
		}
		signature.setStart(this.start);
		this.start += signature.getChunkLength();

		return signature;
	}
    public PNGChunk readChunk() throws IOException {
		var nextChunk = new PNGChunk();
		nextChunk.setStart(this.start);

		int length = ByteBuffer.wrap(readByteArray(this.start, 4)).getInt();
		nextChunk.setChunkLength(length);

		this.start += 4;
		var chunkType = new String(readByteArray(this.start, 4));
		nextChunk.setChunkType(chunkType);

		this.start += 4;
		nextChunk.setChunkData(readByteArray(this.start, nextChunk.getChunkLength()));

		this.start += nextChunk.getChunkLength();
		int crc = ByteBuffer.wrap(readByteArray(this.start, 4)).getInt();
		nextChunk.setCRC(crc);

		this.start += 4;
        return nextChunk;
    }
    public boolean stillChunks() throws IOException {
		try {
			readNthByte(this.start);

			return true;
		} catch (EOFException e) {
			// e.printStackTrace();
			// System.err.println(e.getMessage());
			return false;
		}
    }
}
