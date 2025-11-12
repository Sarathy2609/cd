%option noyywrap
%{
#include "Parser6.tab.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
extern int yylineno;
void yyerror(const char *s);
%}

%%

[0-9]+ {
    yylval.node.isConst = 1;
    yylval.node.value = atof(yytext);
    sprintf(yylval.node.expr, "%s", yytext);       // optimized
    sprintf(yylval.node.original, "%s", yytext);   // original
    return NUM;
}

[a-zA-Z_][a-zA-Z0-9_]* {
    yylval.node.isConst = 0;
    strcpy(yylval.node.expr, yytext);       // optimized
    strcpy(yylval.node.original, yytext);   // original
    return ID;
}

"+"     { return PLUS; }
"-"     { return MINUS; }
"*"     { return MULT; }
"/"     { return DIV; }
"("     { return '('; }
")"     { return ')'; }

[ \t]+  { }
\n      { return '\n'; }
.       { yyerror("Invalid character"); }

%%
