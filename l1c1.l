%%
.	{printf("Character");}
%%
int yywrap()  
{
    return 1;
}
main()
{
yylex();
printf("Hello World");
}
