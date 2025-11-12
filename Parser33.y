%{
#include <stdio.h>
#include <stdlib.h>
void yyerror(const char *s);
int yylex(void);
%}

%token FOR WHILE IF ELSE SWITCH CASE DEFAULT
%token ID NUM
%token ASSIGN PLUS MINUS MULT DIV INCR DECR
%token EQ NE LT GT LE GE
%token LPAREN RPAREN LBRACE RBRACE SEMICOLON COLON

%left PLUS MINUS
%left MULT DIV
%left EQ NE LT GT LE GE

%%

input:
      /* empty */
    | input statement
    ;

statement:
      FOR LPAREN ID ASSIGN expr SEMICOLON expr SEMICOLON ID INCR RPAREN LBRACE statements RBRACE
        { printf("Valid FOR loop\n"); }
    | WHILE LPAREN expr RPAREN LBRACE statements RBRACE
        { printf("Valid WHILE loop\n"); }
    | IF LPAREN expr RPAREN LBRACE statements RBRACE else_if_chain else_part
        { printf("Valid IF-ELSE-IF-ELSE statement\n"); }
    | SWITCH LPAREN expr RPAREN LBRACE case_list RBRACE
        { printf("Valid SWITCH statement\n"); }
    | ID ASSIGN expr SEMICOLON
        { printf("Valid Assignment\n"); }
    | expr SEMICOLON
        { printf("Valid Expression\n"); }
    ;

else_if_chain:
      /* empty */
    | else_if_chain ELSE IF LPAREN expr RPAREN LBRACE statements RBRACE
    ;

else_part:
      /* empty */
    | ELSE LBRACE statements RBRACE
    ;

statements:
      /* empty */
    | statements statement
    ;

case_list:
      CASE NUM COLON statements
    | case_list CASE NUM COLON statements
    | case_list DEFAULT COLON statements
    ;

expr:
      expr PLUS expr
    | expr MINUS expr
    | expr MULT expr
    | expr DIV expr
    | expr EQ expr
    | expr NE expr
    | expr LT expr
    | expr GT expr
    | expr LE expr
    | expr GE expr
    | LPAREN expr RPAREN
    | NUM
    | ID
    ;

%%

int main() {
    printf("Enter C control structures:\n");
    yyparse();
    return 0;
}

void yyerror(const char *s) {
    printf("Invalid Syntax\n");
}
