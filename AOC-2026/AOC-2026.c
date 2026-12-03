extern void helloWorld();

extern void Day1p1();
extern void Day1p2();

extern void Day2p1();
extern void Day2p2();

#include <stdio.h>

int main()
{
	helloWorld();

	printf("DAY 1 - part 1\n");
	Day1p1();
	printf("DAY 1 - part 2\n");
	Day1p2();

	const char* filePath = "..\\Inputs\\Day2\\input1.txt";
	printf("DAY 2 - part 1\n");
	Day2p1(filePath);
	printf("DAY 2 - part 2\n");
	Day2p2();

	return 0;
}