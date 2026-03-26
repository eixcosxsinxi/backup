# Dynamic Controls
## Adding Components at Runtime
Any GUI control can be instantiated in Java at runtime.
- During Window initialization
- Later, in response to an event
Consider:

@FXML VBox vbox;

public void initialize() {
    Button b = new Button("click me");
    b.getStyleClass().add("sample")
    vbox.getChildren().add(b);
}

.sample {
    -fx-font-size: 15
    -fx-color: green
}

## Event Handling
Button b = new Button("Hello");
b.setOnAction(this::onHelloClicked);

:: is "Scope resolution operator"

@FXML
void onHelloClicked(ActionEvent event) {
    // do stuff
    var b = (Button)event.getSource();
    b.getStyleClass.remove("another");
}

All of this stuff is called programatically

btn.setOnAction(e -> onHelloClicked(e)); does the same thing as b.setOnAction(this::onHelloClicked)

## Mouse Events
- onMousePressed
- onMouseMoved (button has to be up)
- onMouseReleased
- onMouseClicked
- onMouseDragged
- onMouseEntered
- onMouseExited

## The Pane
pane is a variable size thing that contains other stuff

## The Lambda
(o, oldVal, newVal) -> onTextChanged(newVal)
// o is the object that triggered the event.
// oldVal is the old value of the object.
// newVal is the value it is going to be.
