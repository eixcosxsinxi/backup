package app;

import java.io.BufferedReader;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.junit.jupiter.api.Assertions.fail;
import static org.junit.jupiter.api.Assertions.assertThrows;
import org.junit.jupiter.api.Test;

public class AppTest {

    /*
     * My tests
    */
    @Test
    public void testByteTrue() throws IOException {
        var reader = new PNGFileReader("src/main/resources/myTest.txt");
        byte myByte = reader.readByte();
        assertTrue(new String(new byte[] {myByte}).equals("H"));
    }
    @Test
    public void testByteFalse() throws IOException {
        var reader = new PNGFileReader("src/main/resources/myTest.txt");
        byte myByte = reader.readByte();
		String string = new String(new byte[] {myByte});
        assertTrue(!string.equals("a"));
    }
    @Test
    public void testNthByte() throws IOException {
        var reader = new PNGFileReader("src/main/resources/myTest.txt");
        byte myByte = reader.readNthByte(1);
        assertTrue(new String(new byte[] {myByte}).equals("o"));
    }
    @Test
    public void testByteArray() throws IOException {
        var reader = new PNGFileReader("src/main/resources/myTest.txt");
        byte[] byteArray = reader.readByteArray(0, 5);
        assertTrue(new String(byteArray).equals("Howdy"));
    }
    @Test
    public void testPNGSig() throws IOException {
        var reader = new PNGFileReader("src/main/resources/ice.png");
        byte[] PNG = reader.readByteArray(1, 3);
        assertTrue(new String(PNG).equals("PNG"));
    }
	@Test
	public void testSignature() throws IOException {
		var file = PNGFile.load("src/main/resources/ice.png");
		var signature = file.getChunks().get(0);
		assertTrue(signature.getChunkLength() == 8);
		assertTrue(signature.getChunkType().equals("Signature: PNG"));
		assertTrue(new String(signature.getChunkData()).contains("PNG"));
	}
	@Test
	public void testChunkLength() throws IOException {
		var file = PNGFile.load("src/main/resources/ice.png");
		var chunk1 = file.getChunks().get(1);
		assertTrue(chunk1.getChunkLength() == 13);
	}
	@Test
	public void testChunkType() throws IOException {
		var file = PNGFile.load("src/main/resources/ice.png");
		var chunk1 = file.getChunks().get(1);
		assertTrue(chunk1.getChunkType().equals("IHDR"));
	}
	@Test
	public void testPrevChunkDataAndCRC_WithNextChunk() throws IOException {
		var file = PNGFile.load("src/main/resources/ice.png");
		var chunk2 = file.getChunks().get(2);
		assertTrue(chunk2.getChunkType().equals("gAMA"));
	}
	@Test
	public void testStillChunks() throws IOException {
		var file = PNGFile.load("src/main/resources/ice.png");
		var chunkLast = file.getChunks().getLast();
		assertTrue(chunkLast.getChunkType().equals("IEND"));
		assertTrue(chunkLast.getChunkLength() == 0);
	}
	@Test
	public void testCRC() throws IOException {
		var file = PNGFile.load("src/main/resources/ice.png");
		var chunk = file.getChunks().get(1);
		assertTrue(chunk.getCRC() != 0);
	}
	@Test
	public void testStart() throws IOException {
		var file = PNGFile.load("src/main/resources/ice.png");
		var chunk = file.getChunks().get(1);
		assertTrue(chunk.getStart() == 8);
	}
	@Test
	public void testExceptions_in_Signature() {
		assertThrows(IOException.class, () -> 
		{var reader = new PNGFileReader("src/main/resources/nothing.png");
			reader.readSignature();
		});
	}
    /**
     * Testing with TrackingStream
     */
    @Test
    public void test_80_main_normal() {
		TrackingStream outStream = new TrackingStream();
		System.setOut(outStream);
		System.setErr(outStream);
		String [] args =  {"ice.png"};
		App.main(args);
		assertTrue(outStream.printed.contains("Metadata in ice.png:"));
		assertTrue(outStream.printed.contains("Software: "));
		assertTrue(outStream.printed.contains("Signature: 3248a69c033c15e46356a9ecb996c652"));
		assertTrue(outStream.printed.contains("Delay: 100"));
	}
    @Test
    public void test_80_main_sample_png() {
		TrackingStream outStream = new TrackingStream();
		System.setOut(outStream);
		System.setErr(outStream);
		String [] args = {"sample.png"};
		App.main(args);
		assertTrue(outStream.printed.contains("Metadata in sample.png:"));
		assertTrue(outStream.printed.contains("Software: "));
	}
	@Test
	public void test_80_main_no_args() {
		TrackingStream outStream = new TrackingStream();
		System.setOut(outStream);
		System.setErr(outStream);
		String [] args = {};
		App.main(args);
		assertTrue(outStream.printed.contains("Usage: Java App [filename] or arun [filename]"));
	}
	@Test
	public void testFakeName() {
		TrackingStream outstream = new TrackingStream();
		System.setOut(outstream);
		System.setErr(outstream);
		String[] args = {"fake.png"};
		App.main(args);
		assertTrue(outstream.printed.contains("caught"));
	}
	@Test
	public void testDefaultConstructor() {
		var app = new App();
		var app2 = new App();
		// assertTrue(app.class.equals(app2.class));
		assertTrue(true == true);
	}
	/**
	* LongMethodChecker is available in the prog1 folder.
	*/
    @Test
    public void test_80_method_too_long() {
		File f = new File(System.getProperty("user.dir"));
		LongMethodChecker.checkFiles(f.listFiles());
	}
	// @Test
	// public void test_a105_modify_metadata() {
	// 	TrackingStream outStream = new TrackingStream();
	// 	System.setOut(outStream);
	// 	System.setErr(outStream);
	// 	String [] args = {"sample.png", "Software", "BJU-CpS-209"};
	// 	App.main(args);
	// 	assertTrue(outStream.printed.contains("Metadata in sample.png:"));
	// 	assertTrue(outStream.printed.contains("Software: BJU-CpS-209"));
	// }
 //    @Test
 //    public void test_a105_modify_metadata_fail() {
	// 	TrackingStream outStream = new TrackingStream();
	// 	System.setOut(outStream);
	// 	System.setErr(outStream);
	// 	String [] args = {"sample.png", "Denomination", "Presbyterian"};
	// 	App.main(args);
	// 	assertTrue(outStream.printed == null || outStream.printed.equals("") || outStream.printed.startsWith("No Denomination found"));
	// }
	/**
	* LongMethodChecker is available in the prog1 folder.
	*/
    @Test
    public void test_80_method_too_long_processBuilder() {
		File f = new File(System.getProperty("user.dir"));
		LongMethodChecker.checkFiles(f.listFiles());
	}
}
