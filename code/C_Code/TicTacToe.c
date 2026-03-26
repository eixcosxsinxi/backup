#include <stdio.h>
#include <stdlib.h>
#include <time.h>

/*These are all my variables most of which are stored as a num so I can type the name of the state*/
#define NUMSTATES 9

enum {NOTHING, CROSS, NOUGHT};
int state[NUMSTATES] = {0, 0, 0, 0, 0, 0, 0, 0, 0};

enum Turn{USER=1, COMPUTER=0};
enum Result {PLAYING, WIN, LOSE, DRAW};
enum Turn turn;
enum Result result;

/*These are some common predelcared functions that will be used often*/
int getint_from_user(char* message);
void plot_stae(int state[]);
int get_computer_decision(int state[], int level);
int CheckState(int state[]);

/*These are the functions that will be used in my main game loop*/
void welcome(void);
int who_goes_first(void);
int play_game(int turn, int level);
void gameover_message(int result);
int play_again(void);
void goodbye(void);

int myRand ()
{
	static int next = 3251; 
	static int count = 0;
	if (count == 0)
	{
		srand((int)time(0));
		next = rand() % 3251;
	}
	else
		next = ((next * next) / 100 ) % 10000;

	count++;
	return next ; 
}

int randint(int limit)
{
	srand((int)time(0));
	return myRand() % (limit);
}

void welcome() /*This welcomes the user when he/she first executes the game*/
{
	printf("Welcome to TIC-TAC-TOE.\n");
	printf("-----------------------\n\n");
	printf("The object of this game is to get a line of X's\n");
	printf("before the computer gets a line of O's. A line may\n");
	printf("be across, down, or diagonal.\n\n");
	printf("The board is labelled from 1 to 9 as follows:\n\n");
	printf("    1|2|3\n");
	printf("    -----\n");
	printf("    4|5|6\n");
	printf("    -----\n");
	printf("    7|8|9\n");
}

int getint_from_user(char* message) /*print a message then get the next character entered*/
{
	printf("%s", message);
	int character;
	scanf("%d", &character);
	return character;
}

int who_goes_first() /*decide who goes first*/
{
	return getint_from_user("\nDo you wish to go first (1-Yes, 0-No) ? ");
}

int CheckState(int state[NUMSTATES]) /*figure out if you won, lost, drew, or are still playing*/
{
	/*states of horizontal win*/
	if ((state[0] == 1) && (state[1] == 1) && (state[2] == 1))
		return WIN;
	else if ((state[3] == 1) && (state[4] == 1) && (state[5] == 1))
		return WIN;
	else if ((state[6] == 1) && (state[7] == 1) && (state[8] == 1))
		return WIN;

	/*states of verticle win*/
	else if ((state[0] == 1) && (state[3] == 1) && (state[6] == 1))
		return WIN;
	else if ((state[1] == 1) && (state[4] == 1) && (state[7] == 1))
		return WIN;
	else if ((state[2] == 1) && (state[5] == 1) && (state[8] == 1))
		return WIN;

	/*states of diagonal win*/
	else if ((state[0] == 1) && (state[4] == 1) && (state[8] == 1))
		return WIN;
	else if ((state[2] == 1) && (state[4] == 1) && (state[6] == 1))
		return WIN;

	/*states of horizontal loss*/
	else if ((state[0] == 2) && (state[1] == 2) && (state[2] == 2))
		return LOSE;
	else if ((state[3] == 2) && (state[4] == 2) && (state[5] == 2))
		return LOSE;
	else if ((state[6] == 2) && (state[7] == 2) && (state[8] == 2))
		return LOSE;

	/*states of verticle loss*/
	else if ((state[0] == 2) && (state[3] == 2) && (state[6] == 2))
		return LOSE;
	else if ((state[1] == 2) && (state[4] == 2) && (state[7] == 2))
		return LOSE;
	else if ((state[2] == 2) && (state[5] == 2) && (state[8] == 2))
		return LOSE;

	/*states of diagonal loss*/
	else if ((state[0] == 2) && (state[4] == 2) && (state[8] == 2))
		return LOSE;
	else if ((state[2] == 2) && (state[4] == 2) && (state[6] == 2))
		return LOSE;

	/*states of continue and draw*/
	else
	{
		for (int i = 0; i < 9; i++)
		{
			if (state[i] == 0)
				return PLAYING;
		}
		return DRAW;
	}
}

int ChangeTurn(int turn) /*self explanatory*/
{
	if (turn == USER)
		return COMPUTER;
	else if (turn == COMPUTER)
		return USER;
	else
		return 3;
}

int GetAlmostWin(int state[]);

int get_computer_decision(int state[], int level)
{
	int count = 0;
	int SizeOfOpen = 0;

	if (level == 1)
	{
	GotoRandom:
		for (int i = 0; i < 9; i++)
		{
			if (state[i] == 0)
				count++;
		}
		int open[count];
		for (int j = 0; j < 9; j++)
		{
			if (state[j] == 0)
			{
				open[SizeOfOpen] = j;
				SizeOfOpen++;
			}
		}

		int random = randint(count);
		return open[random];
	}
	else if (level == 2)
	{
		int canBlock = GetAlmostWin(state);

		if (canBlock == -1)
			goto GotoRandom;

		return canBlock;
	}
	else
	{
		printf("\nI don't know how you got here...");
		return 3;
	}
}

int GetAlmostWin(int state[])
{
	/* Horizontal States */
	/*two in a row*/
	if ((state[0] == state[1]) && state[2] == 0)
		return 2;
	else if ((state[1] == state[2]) && state[0] == 0)
		return 0;
	else if ((state[3] == state[4]) && state[5] == 0)
		return 5;
	else if ((state[4] == state[5]) && state[3] == 0)
		return 3;
	else if ((state[6] == state[7]) && state[8] == 0)
		return 8;
	else if ((state[7] == state[8]) && state[6] == 0)
		return 6;

	/*two on the outsides*/
	else if ((state[0] == state[2]) && state[1] == 0)
		return 1;
	else if ((state[3] == state[5]) && state[4] == 0)
		return 4;
	else if ((state[6] == state[8]) && state[7] == 0)
		return 7;
	
	/* Vertical States */
	/*two in a row*/
	else if ((state[0] == state[3]) && state[6] == 0)
		return 6;
	else if ((state[3] == state[6]) && state[0] == 0)
		return 0;
	else if ((state[1] == state[4]) && state[7] == 0)
		return 7;
	else if ((state[4] == state[7]) && state[1] == 0)
		return 1;
	else if ((state[2] == state[5]) && state[8] == 0)
		return 8;
	else if ((state[5] == state[8]) && state[2] == 0)
		return 2;

	/*two on the outsides*/
	else if ((state[0] == state[6]) && state[3] == 0)
		return 3;
	else if ((state[1] == state[7]) && state[4] == 0)
		return 4;
	else if ((state[2] == state[8]) && state[5] == 0)
		return 5;

	/* Diagonal States */
	/*two in a row*/
	else if ((state[0] == state[4]) && state[8] == 0)
		return 8;
	else if ((state[4] == state[8]) && state[0] == 0)
		return 0;
	else if ((state[2] == state[6]) && state[4] == 0)
		return 4;
	else if ((state[4] == state[6]) && state[2] == 0)
		return 2;

	/*two on the outsides*/
	else if ((state[0] == state[8]) && state[4] == 0)
		return 4;
	else if ((state[2] == state[6]) && state[4] == 0)
		return 4;

	/* What happens if there are no possible blocks or wins? */
	else
		return -1;
}

void ViewBoard(int state[]);

int play_game(int turn, int level) /*main game play*/
{
	int StillPlaying = CheckState(state);

	while (StillPlaying == PLAYING)
	{
		if (turn == USER)
		{
			int place;
		GetPlace:
			place = getint_from_user("\nYour turn (1-9): ") - 1;
			if (state[place] != 0)
			{
				printf("\nSomeone has already played that.");
				goto GetPlace;
			}
			state[place] = 1;
			ViewBoard(state);
			StillPlaying = CheckState(state);
		}
		else if (turn == COMPUTER)
		{
			printf("\nThe computer has played.\n");
			int place = get_computer_decision(state, level);
			state[place] = 2;
			ViewBoard(state);
			StillPlaying = CheckState(state);
		}
		else
		{
			printf("idk who is playing\n");
			StillPlaying = CheckState(state);
		}
		turn = ChangeTurn(turn);
	}
	return CheckState(state);
}

void gameover_message(int result) /*takes the result of game and prints an appropriate message*/
{
	if (result == 1)
		printf("\nYou win. Congragulations!!\n");
	else if (result == 2)
		printf("\nYou lose. Better luck next time.\n");
	else if (result == 3)
		printf("\nIts a draw. How dull.\n");
	else
		printf("\nthis state shouldn't happen. i may add a goto statemente here...");
}

void ViewBoard(int state[]) /*self explanatory*/
{
	/*print spot 0*/
	printf("\n");
	if (state[0] == 0)
		printf(" ");
	else if (state[0] == 1)
		printf("X");
	else if (state[0] == 2)
		printf("O");
	else
		printf("?");
	printf("|");

	/*print spot 1*/
	if (state[1] == 0)
		printf(" ");
	else if (state[1] == 1)
		printf("X");
	else if (state[1] == 2)
		printf("O");
	else
		printf("?");
	printf("|");

	/*print spot 2*/
	if (state[2] == 0)
		printf(" ");
	else if (state[2] == 1)
		printf("X");
	else if (state[2] == 2)
		printf("O");
	else
		printf("?");
	printf("\n-----\n");

	/*print spot 3*/
	if (state[3] == 0)
		printf(" ");
	else if (state[3] == 1)
		printf("X");
	else if (state[3] == 2)
		printf("O");
	else
		printf("?");
	printf("|");

	/*print spot 4*/
	if (state[4] == 0)
		printf(" ");
	else if (state[4] == 1)
		printf("X");
	else if (state[4] == 2)
		printf("O");
	else
		printf("?");
	printf("|");

	/*print spot 5*/
	if (state[5] == 0)
		printf(" ");
	else if (state[5] == 1)
		printf("X");
	else if (state[5] == 2)
		printf("O");
	else
		printf("?");
	printf("\n-----\n");

	/*print spot 6*/
	if (state[6] == 0)
		printf(" ");
	else if (state[6] == 1)
		printf("X");
	else if (state[6] == 2)
		printf("O");
	else
		printf("?");
	printf("|");

	/*print spot 7*/
	if (state[7] == 0)
		printf(" ");
	else if (state[7] == 1)
		printf("X");
	else if (state[7] == 2)
		printf("O");
	else
		printf("?");
	printf("|");

	/*print spot 8*/
	if (state[8] == 0)
		printf(" ");
	else if (state[8] == 1)
		printf("X");
	else if (state[8] == 2)
		printf("O");
	else
		printf("?");
	printf("\n");
}

int play_again() /*will reset board and start over*/
{
	int check = getint_from_user("\nDo you wish to play again (1-Yes, 0-No) ");
	if (check == 1)
	{
		for (int j = 0; j < 9; j++)
			state[j] = 0;
		return 1;
	}
	else if (check == 0)
		return 0;
	else
		printf("don't know how you got here... may add goto statement...\n");
	return 0;
}

void goodbye() /*this is the goodbye message*/
{
	printf("\nGoodbye! Thanks for playing! :)\n");
}

int main(void)
{
	int turn;
	int result;
	int newgame = 1;
	int level;

	welcome();

	while (newgame)
	{
		turn = who_goes_first();
	GetLevel:
		level = getint_from_user("\nDifficulty level (1-Easy, 2-Hard) ");
		if (level == 1 || level == 2)
			result = play_game(turn, level);
		else
			goto GetLevel;
		gameover_message(result);
		newgame = play_again();
	}

	goodbye();
	return 0;
}
