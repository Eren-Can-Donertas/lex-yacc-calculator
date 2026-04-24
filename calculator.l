%{
#include "y.tab.h"
#include <stdlib.h>
#include <stdio.h>
%}

%%

[0-9]+\.[0-9]+  { yylval.dval = atof(yytext); return NUMBER; }
[0-9]+\.        { yylval.dval = atof(yytext); return NUMBER; }
\.[0-9]+        { yylval.dval = atof(yytext); return NUMBER; }
[0-9]+          { yylval.dval = atof(yytext); return NUMBER; }

[a-zA-Z][a-zA-Z0-9_]*  { yylval.sval = strdup(yytext); return IDENTIFIER; }

"**"    { return POW; }
"^"     { return POW; }
"+"     { return PLUS; }
"-"     { return MINUS; }
"*"     { return TIMES; }
"/"     { return DIVIDE; }
"("     { return LPAREN; }
")"     { return RPAREN; }
"="     { return ASSIGN; }

\n      { return '\n'; }
[ \t]   { }

.       { printf("error: unknown character '%s'\n", yytext); fflush(stdout); }

%%

int yywrap(void) { return 1; }
