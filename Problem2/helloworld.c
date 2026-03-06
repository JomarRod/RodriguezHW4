//helloworld.c
//C program that writes "Hello World!" amount of times inputted

#include <stdio.h>
#include <stdlib.h>

int main(int argc, char *argv[])
{
	//Check number of args is accurate
	if (argc != 2)
	{
		printf("Error: needs command line argument\n");
		printf("e.g: helloworld <n>\n");
		return 1;
	}

	int n = atoi(argv[1]);

	for (int i = 0; i < n; i++)
	{
		printf("Hello World!\n");
	}

	return 0;
}
