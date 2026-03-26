import java.util.*;

import java.io.*;

public class JavaTest
{
	public static void main(String args[])
	{
		try {
			var builder = new ProcessBuilder("bash", "--norc", "--noprofile", "-c", "java Test.java");
			Process process = builder.start();
			InputStream is = process.getInputStream();
			var isr = new InputStreamReader(is);
			var br = new BufferedReader(isr);
			String line = br.readLine();
			System.out.print(line);
		} catch (Exception e) {
			System.out.println(e.getMessage());
		}
	}
}
