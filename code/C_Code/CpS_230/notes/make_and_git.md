### Make
CMake generates a Makefile from your CMakeLists.txt

cmake_minimum_required(VERSION 3.28)

priject(program1)

add_executable(program1 prog1.c bbc.c bbc.h)
add_executable(test1 test1.c bbc.c bbc.h)

### Git
from scratch: git init .
from remote: git clone <url>
    if you have to log in: gh auth creds
status: git status :current status
stage: git add .
git ignore
.gitignore: a.out, .o, .gitignore, ...
unstage: git remove <file>
commit -m "comment"
git pull and push for remote repositories

branching (tricky)

create: git branch <name>
switch: git checkout <name>
merge: git checkout <branch copying to>
git merge <branch copying from>
git push --delete origin <branch name>
fetch: git fetch gets remote branch metadata (including branches)

rollback
log: git log

git checkout <sha1 id>
