#include<stdio.h>
#define size 100

int top=-1;
int s[size];

void push(int x)
{
	if(top>=size-1)
	{
		printf("\nStack OverFlow\n");
		return;
	}
	top++;
	s[top]=x;
	printf("Pushed %d onto stack\n",x);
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

void display()
{
	int i;
	
	if(top==-1)
	{
		printf("\nStack Empty\n");
		return;
	}
	
	printf("\nStack Elements(Top To Bottom)\n");
	
	for(i=top;i>=0;i--)
	{
		printf("%d\n",s[i]);
	}
}

void main()
{
	int c,n;
	while(1)
	{
		printf("\n1.Push\n2.Pop\n3.Display\n4.Exit");	
		printf("\nEnter Your Choice:");
		scanf("%d",&c);
		
		switch(c)
			{
			case 1:
				printf("Enter Element For Push:");
				scanf("%d",&n);
				push(n);
				break;
			case 2:
				
				printf("\nSuccesfully Poped %d\n",pop());
				break;
			case 3:
				printf("\nStack Elements Are:\n");
				display();
				break;
			case 4:
				printf("Exit.......");
				return;
			default:
				printf("\nInvalid Choice:");
		}
	}
} 
