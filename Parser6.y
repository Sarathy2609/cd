%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
void yyerror(const char *s);
int yylex(void);
extern int yylineno;
%}

%code requires {
typedef struct Node {
    int isConst;
    double value;
    char expr[100];      // optimized expression
    char original[100];  // original input
} Node;
}

%union {
    Node node;
}

%token <node> NUM ID
%token PLUS MINUS MULT DIV
%type <node> expr

%left PLUS MINUS
%left MULT DIV

%%

input:
      /* empty */
    | input expr '\n' {
        printf("Expression: %s\nOptimized: %s\n\n", $2.original, $2.expr);
    }
    | input '\n' { }
    | error '\n' { yyerrok; }
    ;

expr:
      expr PLUS expr {
          // original expression
          sprintf($$.original, "%s + %s", $1.original, $3.original);

          // optimized expression
          if ($1.isConst && $3.isConst) {
              $$.isConst = 1;
              $$.value = $1.value + $3.value;
              sprintf($$.expr, "%.0f", $$.value);
              printf("Technique: Constant Folding\n");
          } else if ($3.isConst && $3.value==0) {
              $$.isConst = 0;
              strcpy($$.expr, $1.expr);
              printf("Technique: Algebraic Transformation\n");
          } else if ($1.isConst && $1.value==0) {
              $$.isConst = 0;
              strcpy($$.expr, $3.expr);
              printf("Technique: Algebraic Transformation\n");
          } else {
              $$.isConst = 0;
              sprintf($$.expr, "%s + %s", $1.expr, $3.expr);
          }
      }
    | expr MINUS expr {
          sprintf($$.original, "%s - %s", $1.original, $3.original);

          if ($1.isConst && $3.isConst) {
              $$.isConst = 1;
              $$.value = $1.value - $3.value;
              sprintf($$.expr, "%.0f", $$.value);
              printf("Technique: Constant Folding\n");
          } else if (strcmp($1.expr,$3.expr)==0) {
              $$.isConst = 1;
              $$.value = 0;
              sprintf($$.expr,"0");
              printf("Technique: Algebraic Transformation\n");
          } else {
              $$.isConst = 0;
              sprintf($$.expr,"%s - %s",$1.expr,$3.expr);
          }
      }

   | expr MULT expr {
    sprintf($$.original, "%s * %s", $1.original, $3.original);

    if ($1.isConst && $3.isConst) {   // Constant Folding
        $$.isConst = 1;
        $$.value = $1.value * $3.value;
        sprintf($$.expr, "%.0f", $$.value);
        printf("Technique: Constant Folding\n");
    } else if (($1.isConst && $1.value==0) || ($3.isConst && $3.value==0)) {  // Multiply by 0
        $$.isConst = 1;
        $$.value = 0;
        sprintf($$.expr,"0");
        printf("Technique: Algebraic Transformation\n");
    } else if ($1.isConst && $1.value==1) {  // Multiply by 1
        $$.isConst = 0; 
        strcpy($$.expr,$3.expr);
        printf("Technique: Algebraic Transformation\n");
    } else if ($3.isConst && $3.value==1) {  // Multiply by 1
        $$.isConst = 0; 
        strcpy($$.expr,$1.expr);
        printf("Technique: Algebraic Transformation\n");
    } else if ($3.isConst && $3.value > 1 && $3.value < 10) {  // Strength Reduction for small integers
        $$.isConst = 0;
        strcpy($$.expr, $1.expr);
        for (int i = 1; i < $3.value; i++) {
            char temp[100];
            sprintf(temp, "%s + %s", $$.expr, $1.expr);
            strcpy($$.expr, temp);
        }
        printf("Technique: Strength Reduction\n");
    } else if ($1.isConst && $1.value > 1 && $1.value < 10) {  // Strength Reduction on left side
        $$.isConst = 0;
        strcpy($$.expr, $3.expr);
        for (int i = 1; i < $1.value; i++) {
            char temp[100];
            sprintf(temp, "%s + %s", $$.expr, $3.expr);
            strcpy($$.expr, temp);
        }
        printf("Technique: Strength Reduction\n");
    } else {  // Default expression
        $$.isConst = 0;
        sprintf($$.expr,"%s * %s",$1.expr,$3.expr);
    }
}

    | expr DIV expr {
          sprintf($$.original, "%s / %s", $1.original, $3.original);

          if ($1.isConst && $3.isConst) {
              $$.isConst = 1;
              $$.value = $1.value / $3.value;
              sprintf($$.expr,"%.0f", $$.value);
              printf("Technique: Constant Folding\n");
          } else if ($3.isConst && $3.value==2) {
              $$.isConst = 0;
              sprintf($$.expr,"%s * 0.5",$1.expr);
              printf("Technique: Strength Reduction\n");
          } else {
              $$.isConst = 0;
              sprintf($$.expr,"%s / %s",$1.expr,$3.expr);
          }
      }
    | '(' expr ')' {
          $$.isConst = $2.isConst; 
          $$.value = $2.value; 
          strcpy($$.expr, $2.expr); 
          strcpy($$.original, $2.original);
      }
    | NUM  { 
          $$.isConst = $1.isConst; 
          $$.value = $1.value; 
          strcpy($$.expr, $1.expr); 
          strcpy($$.original, $1.original);
      }
    | ID   { 
          $$.isConst = 0; 
          strcpy($$.expr, $1.expr); 
          strcpy($$.original, $1.original);
      }
    ;

%%

int main() {
    printf("Enter expressions (e.g., 5 + 7, x * 2, (2+3)*4):\n");
    yyparse();
    return 0;
}

void yyerror(const char *s) {
    printf("PARSER ERROR at line %d: %s\n", yylineno, s);
}
