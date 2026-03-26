package app;

import java.io.IOException;
import java.util.ArrayList;

public class PNGFile {
    private ArrayList<PNGChunk> chunks;

    /*
     * Constructors
    */
    public PNGFile() {
        this(new ArrayList<PNGChunk>());
    }
    public PNGFile(ArrayList<PNGChunk> chunks) {
        this.setChunks(chunks);
    }

    /*
     * Getters and Setters
    */
    public void setChunks(ArrayList<PNGChunk> chunks) {
        this.chunks = chunks;
    }
    public ArrayList<PNGChunk> getChunks() {
        return this.chunks;
    }

    /*
     * Helper Methods
    */
    private void addChunks(PNGChunk chunk) {
        this.chunks.add(chunk);
    }
    public static PNGFile load(String filename) throws IOException {
        var file = new PNGFile();
        var reader = new PNGFileReader(filename);
		var signature = reader.readSignature();
		file.addChunks(signature);

        while (reader.stillChunks()) {
            file.addChunks(reader.readChunk());
        }
        return file;
    }
}
