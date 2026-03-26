#include <stdio.h>

void display_menu();

int main()
{
	display_menu();
	printf("\n");

	int choice;
	scanf("%i", &choice);
	while ((choice > 9) || (choice < 1))

	return 0;
}

void display_menu()
{
	printf("\nWelcome to the Managment System\n");
	printf("Here are the things you can do:\n");
	printf("\n");
	printf("1: Add Items\n");
	printf("2: View Inventory\n");
	printf("3: Search Items\n");
	printf("4: Update Items\n");
	printf("5: Delete Items\n");
	printf("6: Save to File\n");
	printf("7: Load File\n");
	printf("8: get brief description of each thing\n");
	printf("9: Exit\n");
}
