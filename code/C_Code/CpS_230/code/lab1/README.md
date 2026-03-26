# Lab 1: Getting Started with C
## Preliminaries
### Get Ready to Compile
You will need a C compiler (and debugger) to create, test, and debug your C programs. Our standard class platform will be **Linux**, though until we start writing programs in assembly code directly (later on) any C-standards-compliant platform will work.

I will assume you will be using [Visual Studio Code](https://code.visualstudio.com/) with the official C/C++ extension installed. Setup guides are available at the VS Code website:

* [native Linux](https://code.visualstudio.com/docs/cpp/config-linux) (with gcc/gdb)
* [WSL on Windows](https://code.visualstudio.com/docs/cpp/config-wsl) (with gcc/gdb)
* [macOS](https://code.visualstudio.com/docs/cpp/config-clang-mac) (with clang/lldb)
## Goals
* Successfully compile and run a provided C program
* Successfully modify/personalize the provided program
* Gain confidence in your ability to compile C code via both the command line and the VS Code integrated development environment (IDE)
* Learn how to use the IDE’s debugging features
* Get exposed to command line debugging with `gdb`/`lldb`
## Getting Started
1. Create a new folder for your lab1 work (e.g., `/home/alice/cps230/lab1`)
2. Open that `lab1` folder using VS Code’s “Open Folder” option from the File menu
3. Add a new file to the folder, naming it `hello.c`
4. Paste (or type) the following code into `hello.c`:
```
#include <stdio.h>

int main() {
    printf("hello, world!\n");
    return 0;
}
```
Don’t forget to save `hello.c` before continuing

## Running in the IDE
First, use the IDE “run” button to compile and run your program. (See the getting started guide’s [section on running programs](https://code.visualstudio.com/docs/cpp/config-linux#_run-helloworldcpp) for help if you need it.)

You should see the `hello, world!` message appear in the terminal window that opens in the bottom of the VS Code workspace, probably interspersed with other messages about programs running and/or terminating.

Now, use the IDE to set a breakpoint on the call to the `printf` and use the IDE “run” button to debug your program. (See the getting started guide’s [sections on debugging programs](https://code.visualstudio.com/docs/cpp/config-linux#_debug-helloworldcpp) for help if you need it.)

All the usual graphical debugger features are available: breakpoints, single-stepping, inspecting variable values, etc.

## Running in the Terminal
Use the VS Code *Terminal* menu’s “New Terminal” option to open a new terminal window

Inside that terminal window, use the `cd` command to navigate to your `lab1` folder.

e.g., `cd /home/alice/cps230/lab1/`

Now compile the code with the following command:

`gcc -g -ohello hello.c`
When running the command you should receive no output. If you do, there was an error. Your response should look like the below.
```
alice@linux:~/cps230/lab1$ gcc -g -ohello hello.c
alice@linux:~/cps230/lab1$
```
**macOS Users**: you may not have `gcc` installed and should use `clang` as your C compiler command (it accepts the same arguments/options as `gcc`)

Now run the code with this command:
```
alice@linux:~/cps230/lab1$ ./hello
```
You should see the `hello, world` output (followed by a new command prompt), like this:
```
alice@linux:~/cps230/lab1$ ./hello
hello, world!
alice@linux:~/cps230/lab1$
```
Do the following experiments, writing down answers to the questions asked (for inclusion in your final lab report). After each suggested change, save the file, recompile it, and re-run `hello`. Restore the file to its original state (i.e., like the original provided code) after each “experiment.”

* What is different about the output when you remove the “\n” from the “hello, world!\n” part?

* What happens when you remove the quotes surrounding “hello, world!\n”?

* What happens when you remove one of the parentheses? One of the curly braces?

* What happens if you delete the very first line (i.e., the line starting with `#include`)?

* What happens if you remove the `-ohello` option from the command to compile the code?

* Personalize your `hello.c` program so that the output looks like this:
```
hello, world!

sincerely,
Alice B. College-Student (acoll555)
```
Unless you happen to be named Alice B. College-Student and/or your BJU login is in fact acoll555, you will need to change both of those, of course…

## GDB
Notice earlier you typed `-g` into the command to compiler your program. This enables symbolic debugging of the compiled program (debugging technically “works” without `-g`, but your life will be unpleasant trying to debug without debugging symbols).

1. Enter the command `gdb ./hello` into your Terminal window
2. Look for the GDB command prompt, `(gdb) `, before typing any commands
3. Set a breakpoint on the main function with the command `break main`
4. Start running your program with the command `run`
5. Use `next` to single-step line by line *without* tracing down into function calls (like `printf`)

You can check out Marc Haisenko’s GDB cheat sheet for a quick reference of GDB commands ([original link](https://darkdust.net/files/GDB%20Cheat%20Sheet.pdf), [local copy](https://protect.bju.edu/cps/courses/cps230/gdb-cheat-sheet.pdf)).

**macOS Users**: You may not have `gdb` installed and can use `lldb` as your low level tool for command-line C debugging. However, note that while `lldb` uses the same style of interface as `gdb` (text commands intersperced with debugger display and program output), its *command language* is significantly different. You will probably need to look for GDB-to-LLDB command translation cheat sheets online to complete this experiment in LLDB.

## Report
Create a GitHub Markdown-formatted report file named `report.md`.

Clearly indicate:

* which lab (number/title) this is
* who you are (name and BJU login name)
* how many hours you worked on the lab
* what issues you encountered and if/how you overcame them
* the answers to the “hello.c experiment” questions posed above
* You may also, of course, add any personal reflections you have about what you learned.

If you need to include any images (e.g., screenshots) in your report, using the standard method of including images in markdown: add the image to the repository and use the following markdown `![Image Title](path/to/image.png)` to inject your image into the markdown.

## Submission
Submit the following files to your Lab 1 submission repository:

* report.md
* hello.c (with any/all modifications made)
See [information](https://github.com/bjucps/submission-system-instructions/blob/master/README-git.md) about how to do that.

## Grading
10 points: completion and presentation
