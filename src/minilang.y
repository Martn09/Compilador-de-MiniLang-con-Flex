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

%type <nodo> programa sentencias sentencia declaracion inicializador asignacion
%type <nodo> expr imprimir lista_expr
%type <nodo> bloque condicional alternativa ciclo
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
programa
    : sentencias {
        raiz = nodo(N_PROGRAMA, $1 ? $1->linea : 1);
        raiz->a = $1;
        $$ = raiz;
      }
    ;

sentencias
    : %empty                  { $$ = NULL; }
    | sentencias sentencia    { $$ = agregar($1, $2); }
    ;

sentencia
    : declaracion
    | asignacion
    | imprimir
    | bloque
    | condicional
    | ciclo
    ;

bloque
    : '{' sentencias '}' {
        $$ = nodo(N_BLOQUE, @1.first_line);
        $$->a = $2;
      }
    ;

condicional
    : SI '(' expr ')' bloque alternativa {
        $$ = nodo(N_SI, @1.first_line);
        $$->a = $3;
        $$->b = $5;
        $$->c = $6;
      }
    ;

/* En sino si, el tercer hijo apunta al siguiente condicional. */
alternativa
    : %empty              { $$ = NULL; }
    | SINO bloque         { $$ = $2; }
    | SINO condicional    { $$ = $2; }
    ;

ciclo
    : MIENTRAS '(' expr ')' bloque {
        $$ = nodo(N_MIENTRAS, @1.first_line);
        $$->a = $3;
        $$->b = $5;
      }
    ;

declaracion
    : TIPO ID inicializador ';' {
        $$ = hoja(N_DECL, $1, @1.first_line);
        $$->nombre = $2;
        $$->a = $3;
      }
    ;

inicializador
    : %empty    { $$ = NULL; }
    | '=' expr  { $$ = $2; }
    ;

asignacion
    : ID '=' expr ';' {
        $$ = nodo(N_ASIG, @1.first_line);
        $$->nombre = $1;
        $$->a = $3;
      }
    ;

imprimir
    : IMPRIMIR '(' lista_expr ')' ';' {
        $$ = nodo(N_IMPRIMIR, @1.first_line);
        $$->a = $3;
      }
    ;

lista_expr
    : expr                  { $$ = $1; }
    | lista_expr ',' expr   { $$ = agregar($1, $3); }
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
