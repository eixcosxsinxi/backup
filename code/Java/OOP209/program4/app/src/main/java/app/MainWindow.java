package app;

import javafx.event.ActionEvent;
import javafx.fxml.FXML;
import javafx.scene.control.*;
import javafx.scene.control.Alert.AlertType;
import javafx.scene.image.Image;
import javafx.scene.image.ImageView;
import javafx.scene.layout.GridPane;
import javafx.stage.Stage;
import javafx.animation.KeyFrame;
import javafx.animation.Timeline;

import app.model.*;

/**
 * MainWindow
 */
public class MainWindow implements Observer {

	final int WATER = 0;
	final int MISS = 1;
	final int HIT = 2;
	final int LEFT = 3;
	final int BOTTOM = 4;
	final int RIGHT = 5;
	final int TOP = 6;
	final int HOR = 7;
	final int VERT = 8;
	final int LEFT_HIT = 9;
	final int BOTTOM_HIT = 10;
	final int RIGHT_HIT = 11;
	final int TOP_HIT = 12;
	final int HOR_HIT = 13;
	final int VERT_HIT = 14;

	Stage titleStage;
	Stage gameStage;

	final int COMPUTER = 0;
	final int PLAYER = 1;

	int rows;
	int cols;
	int[][] grid;
	
	@FXML Label cheatLabel;
	@FXML Label turnLabel;

	@FXML GridPane playerGridPane;
	@FXML GridPane computerGridPane;

	BattleShip battleship;

	public void initialize(Stage titleStage, Stage gameStage, boolean cheat, int difficulty) {
		this.titleStage = titleStage;
		titleStage.hide();
		this.gameStage = gameStage;

		this.rows = difficulty;
		this.cols = difficulty;
		this.grid = new int[rows][cols];

		battleship = new BattleShip(cheat, rows, cols);
		battleship.setObserver(this);
		displayTurn(battleship.getTurn());

		cheatLabel.setText("Cheat On: " + Boolean.toString(battleship.getCheatMode()));

		playerGridPane.setGridLinesVisible(true);
		playerGridPane.setHgap(0);
		playerGridPane.setVgap(0);

		computerGridPane.setGridLinesVisible(true);
		computerGridPane.setHgap(0);
		computerGridPane.setVgap(0);



		for (int pRow = 0; pRow < rows; pRow++) {
			for (int pCol = 0; pCol < cols; pCol++) {
				Button bPlayer = new Button();
				bPlayer.setMinSize(40, 40);
				bPlayer.setMaxSize(40, 40);
				bPlayer.setGraphic(new ImageView(new Image("WATER.png", 40, 40, false, false)));
				String ID = "btnPlayer" + "_" + Integer.toString(pRow) + "_" + Integer.toString(pCol);
				bPlayer.setId(ID);
				playerGridPane.add(bPlayer, pCol, pRow);
			}
		}
		for (int cRow = 0; cRow < rows; cRow++){
			for (int cCol = 0; cCol < cols; cCol++) {
				Button bComputer = new Button();
				bComputer.setMinSize(40, 40);
				bComputer.setMaxSize(40, 40);
				bComputer.setGraphic(new ImageView(new Image("WATER.png", 40, 40, false, false)));
				bComputer.setId("btnComputer" + "_" + Integer.toString(cRow) + "_" + Integer.toString(cCol));
				final String cID = bComputer.getId();
				bComputer.setOnAction(event -> {
					battleship.buttonClick = cID;
					battleship.playTurn();
				});
				computerGridPane.add(bComputer, cCol, cRow);
			}
		}
		battleship.startGame(PLAYER);
		displayGrid(battleship.getPlayerGrid(), battleship.getComputerGrid());
		displayTurn(battleship.getTurn());
	}

	@FXML
	void onCheatMode(ActionEvent event) {
		if (battleship.getCheatMode())
			battleship.setCheatMode(false);
		else
			battleship.setCheatMode(true);
		cheatLabel.setText("Cheat on: " + battleship.getCheatMode());
		displayGrid(battleship.getPlayerGrid(), battleship.getComputerGrid());
	}
	@FXML
	void onChangeClicked(ActionEvent event) {
		battleship.changeTurn();
	}
	@FXML
	void onWinClicked(ActionEvent event) {
		String won;
		if (battleship.getTurn() == PLAYER)
			won = "Player";
		else
			won = "Computer";
		displayAlert(won + " won.");
		gameStage.close();
		titleStage.show();
	}

	@SuppressWarnings("unchecked")
	public <T> boolean isOneOf(T obj, T... choices) {
		for (T choice: choices) {
			if (choice.equals(obj))
				return true;
		}
		return false;
	}

	@Override
	public void displayTurn(int turn) {
		if (turn == COMPUTER)
			turnLabel.setText("Computer's turn");
		else if (turn == PLAYER)
			turnLabel.setText("Player's turn");
		else
			displayAlert("Turn not 'Player' or 'Computer'");
	}
	@Override
	public void displayGrid(int[][] playerGrid, int[][] computerGrid){
		for (int pRow = 0; pRow < grid.length; pRow++) {
			for (int pCol = 0; pCol < grid[0].length; pCol++) {
				String id = "btnPlayer_" + pRow + "_" + pCol;
				var button = (Button) playerGridPane.lookup("#" + id);
				int gridVal = playerGrid[pRow][pCol];

				switch (gridVal) {
					case MISS -> button.setGraphic(new ImageView(new Image("MISS.png", 40, 40, false, false)));
					case LEFT -> button.setGraphic(new ImageView(new Image("LEFT.png", 40, 40, false, false)));
					case HOR -> button.setGraphic(new ImageView(new Image("HOR.png", 40, 40, false, false)));
					case RIGHT -> button.setGraphic(new ImageView(new Image("RIGHT.png", 40, 40, false, false)));
					case TOP -> button.setGraphic(new ImageView(new Image("TOP.png", 40, 40, false, false)));
					case BOTTOM -> button.setGraphic(new ImageView(new Image("BOTTOM.png", 40, 40, false, false)));
					case VERT -> button.setGraphic(new ImageView(new Image("VERT.png", 40, 40, false, false)));
					case HOR_HIT -> button.setGraphic(new ImageView(new Image("HOR_HIT.png", 40, 40, false, false)));
					case RIGHT_HIT -> button.setGraphic(new ImageView(new Image("RIGHT_HIT.png", 40, 40, false, false)));
					case LEFT_HIT -> button.setGraphic(new ImageView(new Image("LEFT_HIT.png", 40, 40, false, false)));
					case BOTTOM_HIT -> button.setGraphic(new ImageView(new Image("BOTTOM_HIT.png", 40, 40, false, false)));
					case VERT_HIT -> button.setGraphic(new ImageView(new Image("VERT_HIT.png", 40, 40, false, false)));
					case TOP_HIT -> button.setGraphic(new ImageView(new Image("TOP_HIT.png", 40, 40, false, false)));

					default -> button.setGraphic(new ImageView(new Image("WATER.png", 40, 40, false, false)));
				}
			}
		}

			for (int cRow = 0; cRow < grid.length; cRow++) {
				for (int cCol = 0; cCol < grid[0].length; cCol++) {
					String id = "btnComputer_" + cRow + "_" + cCol;
					var button = (Button) computerGridPane.lookup("#" + id); 
					int gridVal = computerGrid[cRow][cCol];

				if (battleship.getCheatMode()) {
					
					switch (gridVal) {
						case MISS -> button.setGraphic(new ImageView(new Image("MISS.png", 40, 40, false, false)));
						case LEFT -> button.setGraphic(new ImageView(new Image("LEFT.png", 40, 40, false, false)));
						case HOR -> button.setGraphic(new ImageView(new Image("HOR.png", 40, 40, false, false)));
						case RIGHT -> button.setGraphic(new ImageView(new Image("RIGHT.png", 40, 40, false, false)));
						case TOP -> button.setGraphic(new ImageView(new Image("TOP.png", 40, 40, false, false)));
						case BOTTOM -> button.setGraphic(new ImageView(new Image("BOTTOM.png", 40, 40, false, false)));
						case VERT -> button.setGraphic(new ImageView(new Image("VERT.png", 40, 40, false, false)));
						case HOR_HIT -> button.setGraphic(new ImageView(new Image("HOR_HIT.png", 40, 40, false, false)));
						case RIGHT_HIT -> button.setGraphic(new ImageView(new Image("RIGHT_HIT.png", 40, 40, false, false)));
						case LEFT_HIT -> button.setGraphic(new ImageView(new Image("LEFT_HIT.png", 40, 40, false, false)));
						case BOTTOM_HIT -> button.setGraphic(new ImageView(new Image("BOTTOM_HIT.png", 40, 40, false, false)));
						case VERT_HIT -> button.setGraphic(new ImageView(new Image("VERT_HIT.png", 40, 40, false, false)));
						case TOP_HIT -> button.setGraphic(new ImageView(new Image("TOP_HIT.png", 40, 40, false, false)));

						default -> button.setGraphic(new ImageView(new Image("WATER.png", 40, 40, false, false)));
					}

				} else {
					if (isOneOf(computerGrid[cRow][cCol], LEFT_HIT, RIGHT_HIT, TOP_HIT, BOTTOM_HIT, HOR_HIT, VERT_HIT))
						button.setGraphic(new ImageView(new Image("HIT.png", 40, 40, false, false)));
					else if (isOneOf(computerGrid[cRow][cCol], LEFT, RIGHT, TOP, BOTTOM, HOR, VERT, WATER))
						button.setGraphic(new ImageView(new Image("WATER.png", 40, 40, false, false)));
					else
						button.setGraphic(new ImageView(new Image("MISS.png", 40, 40, false, false)));
				}
			}
		}
	}
	@Override
	public void winGame(boolean won) {
		if (won) {
			if (battleship.getTurn() == COMPUTER)
				displayAlert("Computer won.");
			else if (battleship.getTurn() == PLAYER)
				displayAlert("Player won.");
			gameStage.close();
			titleStage.show();
		}
	}

	private void displayAlert(String text) {
		var alert = new Alert(AlertType.INFORMATION, text);
		alert.show();
	}
}
