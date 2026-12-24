/* MiniLang · E2 · Grupo 2. Las listas conservan el orden del programa. */
%{
#include "comun.h"
#include "ast.h"

int yylex(void);
void yyerror(const char *s);
Nodo *raiz = NULL;

static Nodo *hoja(TipoNodo k, char *texto, int linea) {
    Nodo *n = nodo(k, linea);
    n->texto = texto;
    return n;
}

static Nodo *bin(char *op, Nodo *izq, Nodo *der, int linea) {
    Nodo *n = hoja(N_BINARIO, op, linea);
    n->a = izq;
    n->b = der;
    return n;
}

static Nodo *un(char *op, Nodo *valor, int linea) {
    Nodo *n = hoja(N_UNARIO, op, linea);
    n->a = valor;
    return n;
}
%}

%define parse.error verbose
%locations

%union {
    char *texto;
    struct Nodo *nodo;
}

%token <texto> TIPO ID NUM CAD BOOL
%token SI SINO MIENTRAS IMPRIMIR PARA HACER SEGUN CASO OTRO PROCEDIMIENTO RETORNAR
%token OR AND EQ NE LE GE

%type <nodo> programa elementos elemento sentencia declaracion expr imprimir lista_expr
%expect 0

/* precedencia de menor a mayor (como en C) */
%left OR
%left AND
%left EQ NE
%left '<' '>' LE GE
%left '+' '-'
%left '*' '/' '%'
%precedence '!' UMENOS

%%
programa    : elementos                         { raiz = nodo(N_PROGRAMA, 1); raiz->a = $1; $$ = raiz; }
            ;
elementos   : %empty                            { $$ = NULL; }
            | elementos elemento                { $$ = agregar($1, $2); }
            ;
elemento    : sentencia
            /* COMPLETAR (solo el Grupo 4): | procedimiento */
            ;
sentencia   : declaracion
            | imprimir
            /* COMPLETAR: asignación, si (con y sin sino), mientras, imprimir y la sentencia de su extensión.
               SEMANA 15: recuperación de errores, por ejemplo  | error ';' { $$ = NULL; yyerrok; } */
            ;
declaracion : TIPO ID ';'                       { $$ = nodo(N_DECL, @1.first_line); $$->texto = $1; $$->nombre = $2; }
            | TIPO ID '=' expr ';'              { $$ = nodo(N_DECL, @1.first_line); $$->texto = $1; $$->nombre = $2; $$->a = $4; }
            ;
imprimir    : IMPRIMIR '(' lista_expr ')' ';'   { $$ = nodo(N_IMPRIMIR, @1.first_line); $$->a = $3; }
            ;
lista_expr  : expr                              { $$ = $1; }
            | lista_expr ',' expr               { $$ = agregar($1, $3); }
            ;
/* Cada operador conserva su propia línea, incluso en expresiones multilínea. */
expr
    : ID                { $$ = nodo(N_ID, @1.first_line); $$->nombre = $1; }
    | NUM               { $$ = hoja(N_NUM, $1, @1.first_line); }
    | CAD               { $$ = hoja(N_CAD, $1, @1.first_line); }
    | BOOL              { $$ = hoja(N_BOOL, $1, @1.first_line); }
    | '(' expr ')'      { $$ = $2; }
    | '!' expr          { $$ = un("!", $2, @1.first_line); }
    | '-' expr %prec UMENOS { $$ = un("-", $2, @1.first_line); }
    | expr OR  expr     { $$ = bin("||", $1, $3, @2.first_line); }
    | expr AND expr     { $$ = bin("&&", $1, $3, @2.first_line); }
    | expr EQ  expr     { $$ = bin("==", $1, $3, @2.first_line); }
    | expr NE  expr     { $$ = bin("!=", $1, $3, @2.first_line); }
    | expr '<' expr     { $$ = bin("<", $1, $3, @2.first_line); }
    | expr '>' expr     { $$ = bin(">", $1, $3, @2.first_line); }
    | expr LE  expr     { $$ = bin("<=", $1, $3, @2.first_line); }
    | expr GE  expr     { $$ = bin(">=", $1, $3, @2.first_line); }
    | expr '+' expr     { $$ = bin("+", $1, $3, @2.first_line); }
    | expr '-' expr     { $$ = bin("-", $1, $3, @2.first_line); }
    | expr '*' expr     { $$ = bin("*", $1, $3, @2.first_line); }
    | expr '/' expr     { $$ = bin("/", $1, $3, @2.first_line); }
    | expr '%' expr     { $$ = bin("%", $1, $3, @2.first_line); }
    ;
%%

void yyerror(const char *s) {
    reportar("sintáctico", yylloc.first_line, "%s", s);
}
