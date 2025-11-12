%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define INT 1
#define FLOAT 2

typedef struct { char name[50]; int type; } Symbol;
Symbol symtab[100]; int symcount = 0;

int lookup(char *n) {
    for (int i = 0; i < symcount; i++)
        if (!strcmp(symtab[i].name, n)) return symtab[i].type;
    return -1;
}

void declareVar(char *n, int t) {
    if (lookup(n) != -1) { printf("Error: %s already declared\n", n); return; }
    strcpy(symtab[symcount].name, n); symtab[symcount].type = t; symcount++;
    printf("Declared %s as %s\n", n, (t == INT ? "int" : "float"));
}

const char* typeStr(int t) { return (t == INT ? "int" : "float"); }

void yyerror(const char *s) { printf("Error: syntax error\n"); }
int yylex(void);
%}

%union { int type; char id[50]; }

%token <type> TYPE NUM
%token <id> ID
%token ASSIGN SEMICOLON PLUS MINUS MULT DIV LPAREN RPAREN
%type <type> expr

%left PLUS MINUS
%left MULT DIV

%%

input : /* empty */
      | input stmt
      ;

stmt  : declaration
      | assignment
      ;

declaration
      : TYPE ID SEMICOLON
        { declareVar($2, $1); }
      | TYPE ID ASSIGN expr SEMICOLON
        { if ($1 == INT && $4 == FLOAT)
              printf("Type error: cannot init int with float\n");
          else declareVar($2, $1); }
      ;

assignment
      : ID ASSIGN expr SEMICOLON
        { int t = lookup($1);
          if (t == -1) printf("Error: %s not declared\n", $1);
          else if (t == INT && $3 == FLOAT)
              printf("Type error: cannot assign float to %s (int)\n", $1);
          else printf("Valid assignment of %s to %s\n", typeStr($3), $1); }
      ;

expr  : expr PLUS expr   { $$ = ($1 == FLOAT || $3 == FLOAT) ? FLOAT : INT; }
      | expr MINUS expr  { $$ = ($1 == FLOAT || $3 == FLOAT) ? FLOAT : INT; }
      | expr MULT expr   { $$ = ($1 == FLOAT || $3 == FLOAT) ? FLOAT : INT; }
      | expr DIV expr    { $$ = FLOAT; }
      | LPAREN expr RPAREN { $$ = $2; }
      | NUM              { $$ = $1; }
      | ID               { int t = lookup($1);
                           if (t == -1) { printf("Error: %s not declared\n",$1); $$ = INT; }
                           else $$ = t; }
      ;

%%

int main() {
    printf("Enter declarations/assignments (end with ;):\n");
    yyparse();
    return 0;
}
