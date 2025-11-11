%{
#include <stdio.h>
int words = 0, digits = 0;
%}

%%
[0-9]       {digits++;}
[A-Za-z]+   {words++;}
\n          {/* ignore new line */}
.           {/* ingnore everyting else */}
%%

int yywrap(void){
    return 1;
}
int main(void){
    printf("words counting\n");
    yylex();
    printf("words: %d digits: %d", words, digits);
}
