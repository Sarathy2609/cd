%{
#include <stdio.h>
#include <stdlib.h>
void yyerror(const char *s);
int yylex(void);
%}

%token NUM ID
%token ASSIGN
%token PLUS MINUS MULT DIV
%token LPAREN RPAREN SEMICOLON

%left PLUS MINUS
%left MULT DIV

%%

input:
      /* empty */
    | input line
    ;

line:
      stmt terminator            { printf("Valid Expression\n"); }
    | terminator                 { /* empty line — ignore */ }
    | error terminator           { printf("Invalid Expression\n"); yyclearin; }
    ;

terminator:
      SEMICOLON
    | '\n'
    ;

stmt:
      ID ASSIGN expr
    | expr
    ;

expr:
      expr PLUS expr
    | expr MINUS expr
    | expr MULT expr
    | expr DIV expr
    | LPAREN expr RPAREN
    | NUM
    | ID
    ;

%%

int main() {
    printf("Enter an arithmetic expression (end with ; or newline):\n");
    yyparse();
    return 0;
}

void yyerror(const char *s) {
    printf("Invalid Expression\n");
}
