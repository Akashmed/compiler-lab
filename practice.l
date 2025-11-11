%{
#include <stdio.h>
%}

digit        [0-9]
intnum       {digit}+
decimal      ({digit}+\.{digit}+)|(\.{digit}+)
exponential  ({digit}+(\.{digit}+)?[Ee][\+\-]?{digit}+)
floatnum     {digit}+(\.{digit}+)?([Ee][\+\-]?{digit}+)

%%
{exponential}   { printf("Exponential Float: %s\n", yytext); }
{decimal}       { printf("Decimal Float: %s\n", yytext); }
{intnum}        { printf("Integer: %s\n", yytext); }
.|\n            { /* ignore other chars */ }
%%

int yywrap(void) { return 1; }

int main(void) {
    printf("Testing...\n");
    yylex();
    return 0;
}
