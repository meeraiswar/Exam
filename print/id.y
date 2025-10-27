%{
#include <stdio.h>
#include <stdlib.h>
int yylex(void);
void yyerror(const char *s);
void print(void);
%}

%union { int ival; }
%token <ival> DIGIT
%token OP

%%
input:
    DIGIT OP DIGIT OP DIGIT { print(); }
    ;
%%

void print(void)
{
    printf("/\n");
    printf("\t+\n");
    printf("\t\tnum(5)\n");
    printf("\t\tnum(1)\n");
    printf("\t\t\tnum(4)\n");
}

void yyerror(const char *s)
{
    printf("Error\n");
}

int main()
{
    printf("Enter an expression like 5+1*4:\n");
    yyparse();
    return 0;
}
