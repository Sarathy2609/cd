%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>  // Needed for strdup

int tempCount = 0;
char buffer[20];

char* newTemp() {
    sprintf(buffer, "t%d", tempCount++);
    return strdup(buffer);
}

void yyerror(const char *s);
int yylex(void);
%}

%union {
    char* str;
}

%token <str> NUM ID
%token ASSIGN PLUS MINUS MULT DIV
%type <str> expr

%left PLUS MINUS
%left MULT DIV

%%

input:
      /* empty */
    | input line
    ;

line:
      stmt '\n'           { /* no semicolon */ }
    | stmt ';' '\n'       { /* with semicolon */ }
    ;

stmt:
      ID ASSIGN expr {
          printf("%s = %s\n", $1, $3);
      }
    ;

expr:
      expr PLUS expr {
          $$ = newTemp();
          printf("%s = %s + %s\n", $$, $1, $3);
      }
    | expr MINUS expr {
          $$ = newTemp();
          printf("%s = %s - %s\n", $$, $1, $3);
      }
    | expr MULT expr {
          $$ = newTemp();
          printf("%s = %s * %s\n", $$, $1, $3);
      }
    | expr DIV expr {
          $$ = newTemp();
          printf("%s = %s / %s\n", $$, $1, $3);
      }
    | NUM {
          $$ = strdup($1);  // $1 is already a string
      }
    | ID {
          $$ = strdup($1);  // $1 is already a string
      }
    ;

%%

int main() {
    printf("Enter arithmetic statements (one per line):\n");
    yyparse();
    return 0;
}

void yyerror(const char *s) {
    printf("Invalid Expression\n");
}