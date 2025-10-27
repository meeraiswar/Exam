%{
#include "y.tab.h"
%}
%option noyywrap
%%
[0-9]+   { yylval.ival = atoi(yytext); return DIGIT; }
[+\-*/]  { return OP; }
[ \t\n]  ;
.        ;
%%
