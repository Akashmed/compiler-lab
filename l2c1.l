%{
    #include <stdio.h>
%}

digit [0-9]
alpha [a-zA-Z]

%%
{digit}+    {printf("%s Numbers\n", yytext);}
{alpha}+    {printf("%s alphabet\n", yytext);}
[ \t\n\r]+  ;
%%
int yywrap()
{
	return 1;
}
int main()
{
    yyin = fopen("input.txt","r");
    yylex();
    return 0;
}
