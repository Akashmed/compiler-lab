%{
    #include<stdio.h>
%}
digit   [0-9]
alpha   [a-zA-Z]
alphanum    [a-zA-Z0-9]

%%
"int"|"float"|"double"|"string"    {printf("<datatype,%s>\n", yytext);}
"return"    {printf("<key,%s>\n", yytext);}

","|";"|"="     {printf("<punctuation,%s>\n", yytext);}
{alpha}{alphanum}*    {printf("<identifier,%s>\n", yytext);}
{digit}     {printf("<number,%s>\n", yytext);}
[ \t\n]+   ;
.    {printf("%s", yytext);}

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