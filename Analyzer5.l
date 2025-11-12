%option noyywrap
%{
#include "Parser5.tab.h"

#define INT 1
#define FLOAT 2
%}

%%

"int"      { yylval.type = INT; return TYPE; }
"float"    { yylval.type = FLOAT; return TYPE; }

[0-9]+\.[0-9]+   { yylval.type = FLOAT; return NUM; }
[0-9]+           { yylval.type = INT; return NUM; }

[a-zA-Z_][a-zA-Z0-9_]* { strcpy(yylval.id, yytext); return ID; }

"="        { return ASSIGN; }
";"        { return SEMICOLON; }
"+"        { return PLUS; }
"-"        { return MINUS; }
"*"        { return MULT; }
"/"        { return DIV; }
"("        { return LPAREN; }
")"        { return RPAREN; }

[ \t\n]+   { /* skip */ }
.          { return yytext[0]; }

%%
