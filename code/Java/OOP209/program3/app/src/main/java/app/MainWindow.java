package app;

import javafx.event.ActionEvent;
import javafx.fxml.FXML;
import javafx.scene.control.*;
import javafx.scene.control.Alert.AlertType;

public class MainWindow {

	StudentDirectory instance = StudentDirectory.getInstance();

	int index = instance.getWhichStudent();
	int size = instance.students.size();

	@FXML Label lblName;

	@FXML TextField updName;
	@FXML TextField updRoom;
	@FXML TextField updMajor;

	@FXML Label vwName;
	@FXML Label vwRoom;
	@FXML Label vwMajor;
	@FXML Label vwEmail;
	@FXML Label vwTownie;
	@FXML Label vwYear;

	@FXML CheckBox cbTownie;

	@FXML Slider updYear;

	@FXML
	void _Prev() {
		if (index != 1) {
			instance.prev();
			index = instance.getWhichStudent();
			size = instance.students.size();
			lblName.setText("Student: " + index + " of " + size);
		} else {
			lblName.setText("Already at 1st student.");
		}
		updateView();
	}

	@FXML
	void _Next() {
		if (index != size) {
			instance.next();
			index = instance.getWhichStudent();
			size = instance.students.size();
			lblName.setText("Student: " + index + " of " + size);
		} else {
			lblName.setText("Already at last student.");
		}
		updateView();
	}

	@FXML
	void Update() {
		instance.update(new Student(updName.getText(), "email", updRoom.getText(), updMajor.getText(), (int)updYear.getValue(), 4, cbTownie.isSelected()));
		updateView();
	}

	@FXML
	void Remove() {
		if (size > 0) {
			instance.remove();
			index = instance.getWhichStudent();
			size = instance.students.size();
		} 
		if (size > 0)
			lblName.setText("Student: " + index + " of " + size);
		else
			lblName.setText("There are no more students left.");
		updateView();
	}

	@FXML
	void Create() {
		instance.add(new Student(updName.getText(), "email", updRoom.getText(), updMajor.getText(), 1,1, false));
		index = instance.getWhichStudent();
		size = instance.students.size();
		lblName.setText("Student: " + index + " of " + size);
		updateView();
	}

	public void initialize() {
		lblName.setText("Student: " + index + " of " + size);
	}

	private void updateView() {
		vwName.setText("Name: " + instance.students.get(index-1).getName());
		vwEmail.setText("Email: " + instance.students.get(index-1).getEmail());
		vwRoom.setText("Room: " + instance.students.get(index-1).getRoom());
		vwMajor.setText("Major: " + instance.students.get(index-1).getMajor());
		vwYear.setText("Year: " + instance.students.get(index-1).getYear());
		vwTownie.setText("Town Student: " + instance.students.get(index-1).getTownie());
	}

    // private void displayAlert(String text) {
    //     var alert = new Alert(AlertType.INFORMATION, text);
    //     alert.setHeaderText(null);
    //     alert.show();
    // }
}
