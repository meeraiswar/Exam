%{
#include <stdio.h>
%}
%option noyywrap
%%
.*meer.* { printf("Rejected: contains 'meer'\n"); }
.* { printf("Accepted: %s\n", yytext); }
%%

int main() 
{
 yylex();
 return 0;
}