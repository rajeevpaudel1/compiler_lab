%{
#include <stdio.h>
%}

LETTER      [a-zA-Z]
DIGIT       [0-9]
ID          {LETTER}({LETTER}|{DIGIT}|_)*
NUMBER      {DIGIT}+

%%

"int"       { printf("%s\t: KEYWORD\n", yytext); }
"float"     { printf("%s\t: KEYWORD\n", yytext); }
"char"      { printf("%s\t: KEYWORD\n", yytext); }
"double"    { printf("%s\t: KEYWORD\n", yytext); }
"if"        { printf("%s\t: KEYWORD\n", yytext); }
"else"      { printf("%s\t: KEYWORD\n", yytext); }
"while"     { printf("%s\t: KEYWORD\n", yytext); }
"for"       { printf("%s\t: KEYWORD\n", yytext); }
"return"    { printf("%s\t: KEYWORD\n", yytext); }
"void"      { printf("%s\t: KEYWORD\n", yytext); }

{ID}        { printf("%s\t: IDENTIFIER\n", yytext); }

{NUMBER}    { printf("%s\t: NUMBER\n", yytext); }

"+"         { printf("%s\t: ARITHMETIC OPERATOR\n", yytext); }
"-"         { printf("%s\t: ARITHMETIC OPERATOR\n", yytext); }
"*"         { printf("%s\t: ARITHMETIC OPERATOR\n", yytext); }
"/"         { printf("%s\t: ARITHMETIC OPERATOR\n", yytext); }
"%"         { printf("%s\t: ARITHMETIC OPERATOR\n", yytext); }

"=="        { printf("%s\t: RELATIONAL OPERATOR\n", yytext); }
"!="        { printf("%s\t: RELATIONAL OPERATOR\n", yytext); }
"<="        { printf("%s\t: RELATIONAL OPERATOR\n", yytext); }
">="        { printf("%s\t: RELATIONAL OPERATOR\n", yytext); }
"<"         { printf("%s\t: RELATIONAL OPERATOR\n", yytext); }
">"         { printf("%s\t: RELATIONAL OPERATOR\n", yytext); }

"="         { printf("%s\t: ASSIGNMENT OPERATOR\n", yytext); }

";"         { printf("%s\t: SPECIAL SYMBOL\n", yytext); }
","         { printf("%s\t: SPECIAL SYMBOL\n", yytext); }
"("         { printf("%s\t: SPECIAL SYMBOL\n", yytext); }
")"         { printf("%s\t: SPECIAL SYMBOL\n", yytext); }
"{"         { printf("%s\t: SPECIAL SYMBOL\n", yytext); }
"}"         { printf("%s\t: SPECIAL SYMBOL\n", yytext); }

[ \t\n]+    ;

.           { printf("%s\t: UNKNOWN TOKEN\n", yytext); }

%%

int yywrap(void)
{
    return 1;
}

int main(void)
{
    printf("=========================================\n");
    printf("Lexical Analyzer for Token Recognition\n");
    printf("=========================================\n\n");

    printf("Enter C Program (Ctrl+Z then Enter to Stop):\n\n");

    yylex();

    return 0;
}