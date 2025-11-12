%option noyywrap
%{
#include <stdio.h>
%}

%%

"int"|"float"|"char"|"if"|"else"|"while"|"for"|"return"   { printf("Keyword: %s\n", yytext); }

[a-zA-Z_][a-zA-Z0-9_]*   { printf("Identifier: %s\n", yytext); }

[0-9]+\.[0-9]+           { printf("Constant: %s\n", yytext); }
[0-9]+                   { printf("Constant: %s\n", yytext); }

\"([^\\\"\n]|(\\.))*\"   { printf("String Literal: %s\n", yytext); }

"=="|"!="|"<="|">="|"="|"+"|"-"|"*"|"/"|"%"|"<"|">"|"&&"|"||"|"!"|"&"|"|"|"^"|"~"|"<<"|">>" {
    printf("Operator: %s\n", yytext);
}

"["|"]"|"("|")"|"{"|"}"|";"|","|"."|"->"|":"|"?"          { printf("Punctuator: %s\n", yytext); }

"#"                     { printf("Special Character: %s\n", yytext); }

[ \t\n]+                { /* skip whitespace */ }

.                       { printf("Unknown: %s\n", yytext); }

%%

int main() {
    yylex();
    return 0;
}
