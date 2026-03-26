import java.util.ArrayList;

public class MainWindow {
	private int intVar;
	private String strVar;

	public MainWindow(int intVar, String strVar) {
		this.intVar = intVar;
		this.strVar = strVar;
	}

	public static void main(String[] args) {
		ArrayList<MainWindow> array = new ArrayList<>();
		array.add(new MainWindow(3,"Hello"));
		array.add(new MainWindow(4,"Hi"));
		array.add(new MainWindow(5, "Howdy"));

		for (int i = 0; i < 2; i++) {
			writeValues(array.get(i));
		}
	}

	public static void writeValues(MainWindow array) {
		try (DataOutputStream writer = new DataOutputStream(new FileOutputStream(fileName))) {
            writer.writeInt(array.strVar);
            writer.writeUTF(array.intVar);
        }
	}
}
