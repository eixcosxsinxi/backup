# Getting Started

0. Make sure you have installed the Microsoft Visual Studio Build Tools.  You can install these via [chocolately](https://chocolatey.org/install). First [install Chocolately](https://chocolatey.org/install) using the link provided, then open an administrator command prompt and execute the following command: `choco install visualstudio2022-workload-vctools`.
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

1. Open a **x64 Native Tools Command Prompt for VS 2019** window.  Like this...

    ![Finding the command prompt...](images/lab1_native_vs_prompt.png)

1. ...and use the `cd` command to navigate to your Lab 1 folder.

    ![Finding your folder...](/images/lab1_vs_cd.png)

1. Run the following command *(don't type the `C> `; that's a placeholder to represent your command prompt)*:

        C> cl /Zi hello.c

    That's `cl` as in "cee ell", not "cee one". You should see output like the following, culminating in the command prompt appearing again:

        Microsoft (R) C/C++ Optimizing Compiler Version 19.22.27905 for x64
        Copyright (C) Microsoft Corporation.  All rights reserved.

        hello.c
        Microsoft (R) Incremental Linker Version 14.22.27905.0
        Copyright (C) Microsoft Corporation.  All rights reserved.

        /out:hello.exe
        hello.obj

        C> 

    If so, congratulations, you've compiled a C program at the command line!  If *not*, seek experienced help immediately (e.g., a lab monitor, a veteran student, or your instructor).  **Don't** try to proceed until this step is working!  As a side note, the `/Zi` flag is what will enable debugging in WinDbg (coming up shortly).  If you are not planning to debug, you can leave that off the command doing just `cl hello.c`.

1. Run the program, like this:

        C> hello

    You should see exactly the following output:

        hello, world!

        C> 

    **Note** that your command prompt (which, again, probably isn't exactly `C> `) appears after a blank line
    following the "hello, world!" bit.

1. Experiment with "hello.c".  After each suggested change, save the file, recompile it, and re-run "hello". Restore the file to its original state (i.e., like the original provided code) after each "experiment."

    * What is different about the output when you remove the "\n" from the "hello, world!\n" part?

    * What happens when you remove the quotes surrounding "hello, world!\n"?

    * What happens when you remove one of the parentheses?  One of the curly braces?

    * What happens if you delete the very first line (i.e., the line starting with `#include`)?

1. Personalize your "hello.c" program so that the output looks like this:

        hello, world!

        sincerely,
        Alice B. College-Student (acoll555)

    Unless you happen to be named Alice B. College-Student and/or your BJU login is in fact `acoll555`, you will need to change both of those, of course...

# WinDBG

1. Use the Microsoft Windows Store to download WinDBG Preview.

1. WinDBG knows nothing about projects, only EXE files (and maybe their source code, if it's available)

    * Use `File / Open Executable...` to find and open your EXE file

    * Use `File / Open Source File...` to find and open `hello.c`

    * In the source view, click on a line of code to place the cursor there, then press the **F9** key to set a breakpoint on that line

    * Press **F5** to run the program (it may break before hitting your breakpoint; if it does, just press **F5** again)

1. Experiment with the rather . . . *special* . . . WinDBG user interface.  See if you can figure out how to display variables and memory while debugging.

1. Now experiment with running/stepping through your program.  See if you can retrace all the steps you took in Visual Studio (your search engine is your friend).

1. Be sure to provide screen shots documenting what you were able to achieve using WinDBG in your report! 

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
