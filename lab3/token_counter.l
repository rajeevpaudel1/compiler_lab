%{
#include <stdio.h>

int keywordCount = 0;
int identifierCount = 0;
int operatorCount = 0;
%}

LETTER      [A-Za-z]
DIGIT       [0-9]
ID          {LETTER}({LETTER}|{DIGIT}|_)*

%%

"int"       { keywordCount++; printf("%s\t--> Keyword\n", yytext); }
"float"     { keywordCount++; printf("%s\t--> Keyword\n", yytext); }
"char"      { keywordCount++; printf("%s\t--> Keyword\n", yytext); }
"double"    { keywordCount++; printf("%s\t--> Keyword\n", yytext); }
"if"        { keywordCount++; printf("%s\t--> Keyword\n", yytext); }
"else"      { keywordCount++; printf("%s\t--> Keyword\n", yytext); }
"while"     { keywordCount++; printf("%s\t--> Keyword\n", yytext); }
"for"       { keywordCount++; printf("%s\t--> Keyword\n", yytext); }
"return"    { keywordCount++; printf("%s\t--> Keyword\n", yytext); }
"void"      { keywordCount++; printf("%s\t--> Keyword\n", yytext); }

{ID}        { identifierCount++; printf("%s\t--> Identifier\n", yytext); }

"+"         { operatorCount++; printf("%s\t--> Operator\n", yytext); }
"-"         { operatorCount++; printf("%s\t--> Operator\n", yytext); }
"*"         { operatorCount++; printf("%s\t--> Operator\n", yytext); }
"/"         { operatorCount++; printf("%s\t--> Operator\n", yytext); }
"%"         { operatorCount++; printf("%s\t--> Operator\n", yytext); }

"="         { operatorCount++; printf("%s\t--> Operator\n", yytext); }

"=="        { operatorCount++; printf("%s\t--> Operator\n", yytext); }
"!="        { operatorCount++; printf("%s\t--> Operator\n", yytext); }
"<"         { operatorCount++; printf("%s\t--> Operator\n", yytext); }
">"         { operatorCount++; printf("%s\t--> Operator\n", yytext); }
"<="        { operatorCount++; printf("%s\t--> Operator\n", yytext); }
">="        { operatorCount++; printf("%s\t--> Operator\n", yytext); }

[0-9]+      ;

";"         ;
","         ;
"("         ;
")"         ;
"{"         ;
"}"         ;

[ \t\n]     ;

.           ;

%%

int yywrap()
{
    return 1;
}

int main()
{
    printf("========================================\n");
    printf(" Token Counter using Flex\n");
    printf("========================================\n\n");

    printf("Enter C Program (Ctrl+Z then Enter to stop):\n\n");

    yylex();

    printf("\n=========== RESULT ===========\n");
    printf("Keywords    : %d\n", keywordCount);
    printf("Identifiers : %d\n", identifierCount);
    printf("Operators   : %d\n", operatorCount);

    return 0;
}