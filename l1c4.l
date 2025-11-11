%{
#include <stdio.h>
%}

DIGIT      [0-9]
INT_ONLY   {DIGIT}+
DECIMAL    ({DIGIT}+\.{DIGIT}+)|(\.{DIGIT}+)
EXPONENT   ({DIGIT}+(\.{DIGIT}+)?[Ee][\+\-]?{DIGIT}+)
FLOAT_NUM  {DIGIT}+(\.{DIGIT}+)?([Ee][\+\-]?{DIGIT}+)?

%%
{EXPONENT}   { printf("Exponential Float: %s\n", yytext); }
{DECIMAL}    { printf("Decimal Float: %s\n", yytext); }
{INT_ONLY}   { printf("Integer: %s\n", yytext); }
.|\n         { }
%%
int yywrap(void) { return 1; }

int main(void) {
    printf("Enter input (Ctrl+Z + Enter to stop):\n");
    yylex();
    return 0;
}
