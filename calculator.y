%{
#include <stdio.h>
#include <math.h>
#include <stdlib.h>
#include <string.h>

void yyerror(const char *s);
int  yylex(void);

#define MAX_VARS 64

struct {
    char name[64];
    double val;
} vars[MAX_VARS];

int nvar = 0;

double get_var(char *name) {
    int i;
    for (i = 0; i < nvar; i++) {
        if (strcmp(vars[i].name, name) == 0)
            return vars[i].val;
    }
    printf("error: undefined variable '%s'\n", name);
    return 0.0;
}

void set_var(char *name, double val) {
    int i;
    for (i = 0; i < nvar; i++) {
        if (strcmp(vars[i].name, name) == 0) {
            vars[i].val = val;
            return;
        }
    }
    if (nvar < MAX_VARS) {
        strncpy(vars[nvar].name, name, 63);
        vars[nvar].val = val;
        nvar++;
    }
}
%}

%union {
    double dval;
    char  *sval;
}

%token <dval> NUMBER
%token <sval> IDENTIFIER
%token PLUS MINUS TIMES DIVIDE LPAREN RPAREN POW ASSIGN

%type <dval> expr

%left  PLUS MINUS
%left  TIMES DIVIDE
%right UMINUS
%right POW

%%

input:
      /* empty */
    | input line
    ;

line:
      '\n'
    | expr '\n'
        { printf("= %g\n", $1); fflush(stdout); }
    | IDENTIFIER ASSIGN expr '\n'
        { set_var($1, $3); printf("%s = %g\n", $1, $3); fflush(stdout); free($1); }
    | error '\n'
        { printf("syntax error\n"); fflush(stdout); yyerrok; yyclearin; }
    ;

expr:
      expr PLUS   expr   { $$ = $1 + $3; }
    | expr MINUS  expr   { $$ = $1 - $3; }
    | expr TIMES  expr   { $$ = $1 * $3; }
    | expr DIVIDE expr
        {
            if ($3 == 0.0) {
                printf("error: division by zero\n");
                fflush(stdout);
                $$ = 0.0;
            } else {
                $$ = $1 / $3;
            }
        }
    | expr POW expr      { $$ = pow($1, $3); }
    | LPAREN expr RPAREN { $$ = $2; }
    | MINUS expr %prec UMINUS { $$ = -$2; }
    | NUMBER             { $$ = $1; }
    | IDENTIFIER         { $$ = get_var($1); free($1); }
    ;

%%

void yyerror(const char *s) {
    (void)s;
}

int main(void) {
    yyparse();
    return 0;
}
