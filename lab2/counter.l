%{
#include <stdio.h>

int wordCount = 0;
int lineCount = 0;
int charCount = 0;
%}

%%

\n              { lineCount++; charCount++; }

[ \t]           { charCount++; }

[a-zA-Z0-9_]+   {
                    int i;
                    wordCount++;
                    for(i = 0; yytext[i] != '\0'; i++)
                        charCount++;
                }

.               { charCount++; }

%%

int yywrap()
{
    return 1;
}

int main()
{
    printf("Enter text (Ctrl+Z then Enter to stop):\n\n");

    yylex();

    printf("\nWords      : %d\n", wordCount);
    printf("Lines      : %d\n", lineCount);
    printf("Characters : %d\n", charCount);

    return 0;
}