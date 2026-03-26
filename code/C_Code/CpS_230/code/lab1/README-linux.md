# Getting Started

0. Using your favorite package manager, make sure that both gcc and gdb are installed.
1. [Recommendation] Create a new folder to contain all your Lab 1 work (you could name it, e.g., "lab1")
1. Open "your favorite text editor" (e.g., *Visual Studio Code*, the mighty *Vim*, or the sinister *Emacs*)  and create a new file named "hello.c" in your Lab 1 folder
1. Paste the following code into "hello.c" and save the file:

    ```c
    #include <stdio.h>

    int main() {
        printf("hello, world!\n");
        return 0;
    }
    ```

# Command-Line Fun

1. Open a Terminal.
1. ...and use the `cd` command to navigate to your Lab 1 folder.

    `cd /home/<your user>/cps230/lab1/` (Your path is likely different)

1. Run the following command:

        gcc -g hello.c

    When running the command you should receive no output.  If you do, there was an error.  Your response should look like the below.

        ethanmcgee@ubuntu:~/Desktop$ gcc -g hello.c
        ethanmcgee@ubuntu:~/Desktop$ 

1. Run the program, like this:

        ethanmcgee@ubuntu:~/Desktop$ ./a.out

    You should see exactly the following output:

        hello, world!

1. Experiment with "hello.c".  After each suggested change, save the file, recompile it, and re-run "hello". Restore the file to its original state (i.e., like the original provided code) after each "experiment."

    * What is different about the output when you remove the "\n" from the "hello, world!\n" part?
    because I have downloaded ble.sh to give colors and autofill on bash shell, the ble quits with a return statement that is right after the ! in hello, world!

    * What happens when you remove the quotes surrounding "hello, world!\n"?
    compilation error

    * What happens when you remove one of the parentheses?  One of the curly braces?
    compilation error

    * What happens if you delete the very first line (i.e., the line starting with `#include`)?
    compilation error

1. Personalize your "hello.c" program so that the output looks like this:

        hello, world!

        sincerely,
        Alice B. College-Student (acoll555)

    Unless you happen to be named Alice B. College-Student and/or your BJU login is in fact `acoll555`, you will need to change both of those, of course...

# GDB

1. Notice earlier you typed `-g` into the command to compiler your program.  This enables debugging. So let's use GDB to step through your program.

1. Enter the command `gdb a.out` into your Terminal window.

1. We now have to tell lldb to start a main by entering `b main`.

1. You can now run the program by pressing `r`.  This should print your program allowing you to see which line you're own.  Note that GDB is very powerful and can do all of the things that a normal debugger can (and more).  View this cheatsheet to get an idea of what is possible: https://darkdust.net/files/GDB%20Cheat%20Sheet.pdf.  In particular figure out how to print a variable's value, step over and step into.

# Report

For this and all subsequent labs (unless otherwise indicated), you will turn in an electronic lab report using Github Markdown.

Reports should answer the following questions:

1. How many hours did you work on the lab?
1. Did you encounter any problems and what were they?
1. If yes to the previous question, did you need help to resolve these problems?
1. What did you learn?

If you need to include any images (e.g., screenshots) in your report, using the standard method of including images in markdown: add the image to the repository and use the following markdown `![Image Title](path/to/image.png)` to inject your image into the markdown.

# Submission

Submit the following files to your Lab 1 submission repository:
- `report.md`
- `hello.c` (with any/all modifications made)

See [this](https://github.com/bjucps/submission-system-instructions/blob/master/README-git.md) for information about how to do that.

# Grading

* 10 points: completion and presentation
