%option noyywrap
%{
#include "Parser32.tab.h"
%}

%%

[a-zA-Z_][a-zA-Z0-9_]*   { return ID; }
\n                       { return '\n'; }
[ \t]+                   { /* ignore spaces */ }
.                        { return yytext[0]; }

%%
