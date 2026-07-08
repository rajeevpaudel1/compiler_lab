%{
#include <stdio.h>
%}

LETTER      [A-Za-z]
DIGIT       [0-9]

ID          ({LETTER}|_)([A-Za-z0-9_])*

%%

"int"       { printf("%s --> Keyword\n", yytext); }
"float"     { printf("%s --> Keyword\n", yytext); }
"char"      { printf("%s --> Keyword\n", yytext); }
"double"    { printf("%s --> Keyword\n", yytext); }
"void"      { printf("%s --> Keyword\n", yytext); }
"if"        { printf("%s --> Keyword\n", yytext); }
"else"      { printf("%s --> Keyword\n", yytext); }
"while"     { printf("%s --> Keyword\n", yytext); }
"for"       { printf("%s --> Keyword\n", yytext); }
"return"    { printf("%s --> Keyword\n", yytext); }

{ID}        { printf("%s --> Valid Identifier\n", yytext); }

{DIGIT}[A-Za-z0-9_]*    { printf("%s --> Invalid Identifier\n", yytext); }

[ \t\n]+    ;

.           { printf("%s --> Invalid Input\n", yytext); }

%%

int yywrap()
{
    return 1;
}

int main()
{
    printf("=========================================\n");
    printf(" Identifier Validator using Flex\n");
    printf("=========================================\n\n");

    printf("Enter identifiers (Press Ctrl+Z then Enter to stop):\n\n");

    yylex();

    return 0;
}