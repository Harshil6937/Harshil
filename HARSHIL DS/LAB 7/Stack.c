#include<stdio.h>
#define size 100

int top=-1;
int s[size];

void push(int x)
{
	if(top>=size-1)
	{
		printf("\nStack Overflow");
		return;
	}
	top++;
	s[top]=x;
	printf("\nPushed %d Onto Stack\n",x);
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
	
	printf("\nStack Elements\n");
	
	for(i=top;i>=0;i--)
	{
		printf("%d\n",s[i]);
	}
}

int peek()
{
	if(top==-1)
	{
		printf("\nStack Underflow\n");
		return -1;
	}
	return s[top];
}

int peep(int pos)
{
	if(top-pos+1<0 || pos<=0)
	{
		printf("\nInvalid Position\n");
		return -1;
	}
	return s[top-pos+1];
}

void change(int val,int pos)
{
	if(top-pos+1<0 || pos<=0)
	{
		printf("\nInvalid Position\n");
		return;
	}
	
	s[top-pos+1]=val;
	printf("\nValue Change Successfully...\n");
}

void main()
{
	int c,n,pos,pos1,value;
	
	while(1)
	{
		printf("\n1.Push\n2.Pop\n3.Display\n4.Peek\n5.Peep\n6.Change\n7.Exit\n");
		printf("\nEnter Your Choice:");
		scanf("%d",&c);
		
		switch(c)
		{
			case 1:
				printf("\nEnter Element For Push\n");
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
				printf("\nPeek Element is %d\n",peek());
				break;
			case 5:
				printf("\nEnter Position That You Want to PEEP\n");
				scanf("%d",&pos);
				printf("Peep Element is %d\n",peep(pos));
				break;
			case 6:
				printf("\nEnter Position That You Want to Change\n");
				scanf("%d",&pos1);
				printf("\nEnter Element\n");
				scanf("%d",&value);
				change(value,pos1);
				break;
			case 7:
				printf("Exit.......");
				return;
			default:
				printf("\nInvalid Choice:");
		}
	}
}
