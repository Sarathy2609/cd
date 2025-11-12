%option noyywrap
%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define MAX_SYMBOLS 1000

struct SymbolEntry {
    char* name;
    char* type;
    int scope;
};

struct SymbolEntry symbol_table[MAX_SYMBOLS];
int symbol_count = 0;

char current_type[20] = "";
int scope_level = 0;

void add_to_symbol_table(const char* id, const char* type, int scope) {
    for (int i = 0; i < symbol_count; i++) {
        if (strcmp(symbol_table[i].name, id) == 0 && 
            symbol_table[i].scope == scope) {
            return;
        }
    }
    
    if (symbol_count < MAX_SYMBOLS) {
        symbol_table[symbol_count].name = strdup(id);
        symbol_table[symbol_count].type = strdup(type);
        symbol_table[symbol_count].scope = scope;
        symbol_count++;
    }
}

void print_symbol_table() {
    printf("\nSymbol Table:\n");
    printf("Index\tName\t\tType\tScope\n");
    printf("---------------------------------\n");
    for (int i = 0; i < symbol_count; i++) {
        printf("%d\t%s\t\t%s\t%s\n", 
               i + 1, 
               symbol_table[i].name,
               symbol_table[i].type,
               symbol_table[i].scope == 0 ? "global" : "local");
    }
}
%}

%%

"int"     { 
		strcpy(current_type, "int"); 
		printf("Keyword: %s\n", yytext); }
"float"   { strcpy(current_type, "float"); printf("Keyword: %s\n", yytext); }
"char"    { strcpy(current_type, "char"); printf("Keyword: %s\n", yytext); }
"return"  { printf("Keyword: %s\n", yytext); }
"if"      { printf("Keyword: %s\n", yytext); }
"else"    { printf("Keyword: %s\n", yytext); }
"while"   { printf("Keyword: %s\n", yytext); }
"for"     { printf("Keyword: %s\n", yytext); }

[a-zA-Z_][a-zA-Z0-9_]* {
    printf("Identifier: %s\n", yytext);
    add_to_symbol_table(yytext, current_type[0] ? current_type : "unknown", scope_level);
}

[0-9]+\.[0-9]+ { printf("Constant: %s\n", yytext); }
[0-9]+         { printf("Constant: %s\n", yytext); }

"//".*         { /* skip single-line comments */ }
"/*"([^*]|\*+[^*/])*\*+"/" { /* skip multi-line comments */ }

\"([^\\\"\n]|(\\.))*\" { printf("String Literal: %s\n", yytext); }

"=="|"!="|"<="|">="|"="|"+"|"-"|"*"|"/"|"%"|"<"|">"|"&&"|"||"|"!"|"&"|"|"|"^"|"~"|"<<"|">>" {
    printf("Operator: %s\n", yytext);
}

"["|"]"|"("|")"|"{"|"}"|";"|","|"."|"->"|":"|"?" {
    printf("Punctuator: %s\n", yytext);
}

"#" { printf("Special Character: %s\n", yytext); }

[ \t\n]+ { /* ignore whitespace */ }

%%

int main() {
    yylex();
    print_symbol_table();
    return 0;
}
