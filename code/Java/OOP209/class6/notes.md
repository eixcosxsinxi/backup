## Exception Handling
#### History:
    people in C forgot to check function errors
    therefore in Java, someone is forced to address the error
    if no one address it, the program quits
#### Types:
    Checked:
    - checked exceptions must have handling
    - handle using try-catch, or a throws clause
    - a compile error occurs if you do not handle the exception
    - Example: IOException
    Unchecked or Runtime exceptions do not require handling to compile
    - will still cause a runtime crash if they occur
    Handle with Try-Catch:
        try {
            // do something;
        } catch (Exception ex) {
            // do something else;
        }
    Checked exceptions must say that they are being thrown:
    public void test() throws FileNotFoundException {
        // throw new FileNotFoundException;
    }
    now one other method must try-catch the exception or the program will quit.
## File IO
