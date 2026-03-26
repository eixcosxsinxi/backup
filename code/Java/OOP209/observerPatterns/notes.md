## Model/View Synchronization
#### Synchronization Options

the view always grabs info from the model

how does the view grab the info?
- polling: keep asking every clock cycle (also called the queries model)
    : might be a delay where the poll misses it
    : inefficient
- model can notifiy the view
    : efficient
    : the model can not talk to the view though
- regitstering code with the model
    : the View registers some code with the Model
        does this with lambdas (anonymous methods)
    : this does not violate model-view because no code that the view executes is actually part of the model through lambdas    
    : this is valid and fast.
    : define functional intervade for the view code to be incoked by model
    : define an instance variable in your model class using the interface type
- observers are another option
    : for larger applications, there may be many events
    : the Observer Pattern does this
#### Observer Pattern
define an observer interface containing methods
your view will then implement that interface allowing the view to be swapped out

the view will have a model object
the model will have an observer object

MainWindow.fxml
    buttons ...

MainWindow.java
    onClicked()
        model.move(r,c);

Model
    move(r,c)
        grid(r,c) = x;
        compMove();

compMove()
    r = genRand;
    c = random;
    grid[r,c] = "O";
    

## Timers, Animation, and Sound

Event loop only processes one event at a time.
each event handler must return before another event
while an event is being handeled, no gui elements show

solution: Timer

var keyframe = new KeyFrame(Duration.millis(1000), this::timerExpired);
var timer = new Timeline(keyFrame);
timer.play();

void timerExpired(ActionEvent e) {lblTime}

rest of notes will be posted

timers are a javaFX thing so should be on view side

## Sound
AudioClip explodeClip = new AudioClop(getClass().getResource("/explosion.mp3").toString());

explodeClip.play();
