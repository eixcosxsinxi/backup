package app;

import java.io.IOException;

import javafx.event.ActionEvent;
import javafx.fxml.FXML;
import javafx.fxml.FXMLLoader;
import javafx.scene.Scene;
import javafx.scene.control.Slider;
// import javafx.scene.control.Alert.AlertType;
import javafx.stage.Stage;


public class MainWindow {

    @FXML Slider slDifficulty;

    @FXML
    void onStartClicked(ActionEvent event) throws IOException {
        var loader = new FXMLLoader(getClass().getResource("GameWindow.fxml"));
        var scene = new Scene(loader.load());
        var stage = new Stage();
        stage.setScene(scene);
        stage.show();

        GameWindow gameWindow = loader.getController();
        int upperBound = (int)slDifficulty.getValue();
        gameWindow.initialize(upperBound);
        // displayAlert("Difficulty: " + (int) slDifficulty.getValue());
    }

    // private void displayAlert(String text) {
    //     var alert = new Alert(AlertType.INFORMATION, text);
    //     alert.setHeaderText(null);
    //     alert.show();
    // }
}