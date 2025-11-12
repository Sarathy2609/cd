%option noyywrap
%{
#include "Parser34.tab.h"
#include <stdio.h>
#include <stdlib.h>
%}

%%

[0-9]+                  { yylval = atoi(yytext); return NUM; }
"+"                     { return PLUS; }
"-"                     { return MINUS; }
"*"                     { return MULT; }
"/"                     { return DIV; }
"("                     { return LPAREN; }
")"                     { return RPAREN; }
"\n"                    { return '\n'; }
[ \t]+                  { /* ignore whitespace */ }
.                       { return yytext[0]; }

%%
