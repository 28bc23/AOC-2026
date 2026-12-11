extern void helloWorld();

extern void Day1p1();
extern void Day1p2();

extern void Day2p1(const char* inputPath);
extern void Day2p2();

extern void Day3p1(const char* inputPath);
extern void Day3p2(const char* inputPath);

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

  filePath = "..\\Inputs\\Day3\\input1.txt";
	printf("DAY 3 - part 1\n");
	Day3p1(filePath);
	printf("DAY 3 - part 2\n");
	Day3p2(filePath);

	return 0;
}
