package app;

import javafx.fxml.FXML;
import javafx.scene.control.Label;
import javafx.scene.control.TextField;
import javafx.scene.control.Alert;
import javafx.scene.control.Alert.AlertType;

public class GameWindow {
    @FXML TextField txtGuessValue;
    @FXML Label lblText;
    @FXML Label Title;

    private int random;

    @FXML
    void onGuessClicked() {
        if (Integer.parseInt(txtGuessValue.getText()) < this.random) {
            lblText.setText("Too low!");
        } else if (Integer.parseInt(txtGuessValue.getText()) > this.random) {
            lblText.setText("Too high!");
        } else {
            lblText.setText("Your guess was correct!");
        }
        txtGuessValue.requestFocus();
    }

    @FXML
    void onSecretClicked() {
        displayAlert("Secret is " + this.random);
    }

    public void initialize(int upperBound) {
        int Min = 0;
        int Max = upperBound;

        this.random = Min + (int)(Math.random() * ((Max - Min) + 1));
        Title.setText("Secret number from 1 to " + upperBound);
    }

    private void displayAlert(String text) {
        var alert = new Alert(AlertType.INFORMATION, text);
        alert.setHeaderText(null);
        alert.show();
    }
}
