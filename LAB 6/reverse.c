#include<stdio.h>
#define size 10

int top=-1;
char s[size];

void push(char ch)
{
	if(top>=size-1)
	{
		printf("\nStack OverFlow\n");
		return;
	}	
	top++;
	s[top]=ch;
}
int pop()
{
	if(top==-1)
	{
		printf("\nStack Underflow\n");
		return -1;
	}
	
	return s[top--];
}

void main()
{
	int i;
	char str[size];
	printf("Enter String:");
	scanf("%s",str);
	for(i=0;str[i]!='\0';i++)
	{
		push(str[i]);
	}
	
	printf("Reverse String:");
	for(i=0;str[i]!='\0';i++)
	{
		printf("%c",pop());
	}
}
