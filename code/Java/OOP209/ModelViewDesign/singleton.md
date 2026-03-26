make the construcor private
make a private static instance
provide a read-only static getter method to access it.
class GameState {
    privat int data;
    private GameState() {
        
    }
    private static GameState instance = new GameState();
    public static GameState getInstance() {
        return instance;
    }
}

another example:
- class App {
    Weather w1 = Weather.getInstance(39.0);
    Weather w2 = Weather.getInstance(39.0);
    Weather w3 = Weather.getInstance(39.0);
}

// singleton
- class Weather {
    private boolean isRaining;
    private boolean isSunny;
    private double temperature;

    private Weather() {
        isRaining = isSunny = false;
        tmperature = 60.0;
    }

    private static Weather instance = null;

    public static Weather getInstance(temp) {
        if (instance == null) {
            instance = new Weather();
        }
        instance.temperature = temp;
        return instance;
    }
}
