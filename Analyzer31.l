%option noyywrap
%{
#include "Parser31.tab.h"
#include <stdio.h>
#include <stdlib.h>
%}

%%

[0-9]+                  { return NUM; }
[a-zA-Z_][a-zA-Z0-9_]*  { return ID; }
"="                     { return ASSIGN; }
"("                     { return LPAREN; }
")"                     { return RPAREN; }
"+"                     { return PLUS; }
"-"                     { return MINUS; }
"*"                     { return MULT; }
"/"                     { return DIV; }
";"                     { return SEMICOLON; }

\n                      { return '\n'; }
[ \t]+                  { /* ignore whitespace */ }

.                       { return yytext[0]; }

%%
