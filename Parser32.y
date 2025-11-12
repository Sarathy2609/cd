%{
#include <stdio.h>
#include <stdlib.h>
void yyerror(const char *s);
int yylex(void);
%}

%token ID

%%

input:
      /* empty */
    | input line
    ;

line:
      ID '\n'              { printf("Valid Variable\n"); }
    | '\n'                 { /* empty line — ignore */ }
    | error '\n'           { printf("Invalid Variable\n"); yyclearin; }
    ;

%%

int main() {
    printf("Enter variables (one per line, Ctrl+Z to end):\n");
    yyparse();
    return 0;
}

void yyerror(const char *s) {
    printf("Invalid Variable\n");
}