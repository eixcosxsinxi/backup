# Finite State Machines

- inputs
- states
- set of transitions associated with an input and pointing to a state

## Implementation
enum Input {
    PRESS_B, PRESS_DOWN, RELEASE_DOWN
}

enum State {
    STANDING, JUMPING, DUCKING, DIVING
}

class EnumHero
    private State state;
    public void handInput(Input input)
        switch (state) 
            case STANDING -> {standingCase()}

standingCase() {
    // handle action
    // check what state it should be in
    // change state
}
