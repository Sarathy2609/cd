%{
#include <stdio.h>
#include <stdlib.h>
void yyerror(const char *s);
int yylex(void);
%}

%token NUM
%token PLUS MINUS MULT DIV
%token LPAREN RPAREN

%left PLUS MINUS
%left MULT DIV

%%

input:
      /* empty */
    | input line
    ;

line:
      expr '\n'      { printf("Result = %d\n", $1); }
    | '\n'
    | error '\n'    { printf("Invalid Expression\n"); yyclearin; }
    ;

expr:
      expr PLUS expr    { $$ = $1 + $3; }
    | expr MINUS expr   { $$ = $1 - $3; }
    | expr MULT expr    { $$ = $1 * $3; }
    | expr DIV expr     { 
                            if($3==0) { yyerror("Division by zero"); $$=0; } 
                            else $$ = $1 / $3; 
                         }
    | LPAREN expr RPAREN { $$ = $2; }
    | NUM               { $$ = $1; }
    ;

%%

int main() {
    printf("Enter arithmetic expressions (Ctrl+Z to end):\n");
    yyparse();
    return 0;
}

void yyerror(const char *s) {
    printf("Invalid Expression\n");
}
