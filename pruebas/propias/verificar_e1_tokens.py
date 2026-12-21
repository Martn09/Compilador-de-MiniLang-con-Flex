"""Prueba aislada del lexer: no depende de que yyparse() acepte el programa."""
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess
import shutil
import sys

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / "src"
INPUT = Path(__file__).with_name("e1_tokens.ml")
names = {
    **dict.fromkeys("entero real cadena logico".split(), "TIPO"),
    **dict.fromkeys(("verdadero", "falso"), "BOOL"),
    **{x: x.upper() for x in "si sino mientras imprimir para hacer segun caso otro procedimiento retornar".split()},
    **dict(zip(("||", "&&", "==", "!=", "<=", ">="), ("OR", "AND", "EQ", "NE", "LE", "GE"))),
}
simple = set("-+*/%<>=!(){};,[]:")
# Casos esperados escritos de forma explícita: no se derivan del lexer.
groups = [
    "entero real cadena logico si sino mientras imprimir verdadero falso para hacer segun caso otro procedimiento retornar".split(),
    "|| && == != <= >=".split(),
    list("-+*/%<>=!(){};,[]:"),
    "siempre si2 mientras2 enteroValor verdadero1 retornarValor".split(),
    ["a","==","b","!=","c","<=","d",">=","e","&&","f","||","g"],
    ["v","[","2","]","=","v","[","1","]","+","3",";"],
    ["verdadero","||","falso"],
]

expected = []
for line, group in enumerate(groups, 1):
    for word in group:
        token = names.get(word, word if word in simple else "NUM" if word.isdecimal() else "ID")
        expected.append(f"{line}\t{token}\t{word}")

driver = r'''
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdarg.h>
#include "comun.h"
#include "minilang.tab.h"
extern FILE *yyin;
extern char *yytext;
int yylex(void);
YYSTYPE yylval;
YYLTYPE yylloc;
int num_errores = 0;
char *copiar(const char *s) {
    char *r = malloc(strlen(s) + 1);
    if (!r) exit(2);
    strcpy(r, s);
    return r;
}
void reportar(const char *clase, int linea, const char *fmt, ...) {
    va_list ap;
    va_start(ap, fmt);
    fprintf(stderr, "ERROR %s línea %d: ", clase, linea);
    vfprintf(stderr, fmt, ap);
    fputc('\n', stderr);
    va_end(ap);
    num_errores++;
}
static const char *nombre(int token) {
    switch (token) {
        case TIPO: return "TIPO"; case ID: return "ID"; case NUM: return "NUM";
        case CAD: return "CAD"; case BOOL: return "BOOL";
        case SI: return "SI"; case SINO: return "SINO";
        case MIENTRAS: return "MIENTRAS"; case IMPRIMIR: return "IMPRIMIR";
        case PARA: return "PARA"; case HACER: return "HACER";
        case SEGUN: return "SEGUN"; case CASO: return "CASO"; case OTRO: return "OTRO";
        case PROCEDIMIENTO: return "PROCEDIMIENTO"; case RETORNAR: return "RETORNAR";
        case OR: return "OR"; case AND: return "AND"; case EQ: return "EQ";
        case NE: return "NE"; case LE: return "LE"; case GE: return "GE";
        default: { static char c[2]; c[0] = (char)token; c[1] = 0; return c; }
    }
}
int main(int argc, char **argv) {
    if (argc != 2 || !(yyin = fopen(argv[1], "r"))) return 2;
    int t;
    while ((t = yylex()) != 0) {
        int con_texto = t == TIPO || t == BOOL || t == ID || t == NUM || t == CAD;
        if (con_texto && (!yylval.texto || strcmp(yylval.texto, yytext))) {
            fprintf(stderr, "Valor semántico incorrecto para %s\n", yytext);
            return 2;
        }
        printf("%d\t%s\t%s\n", yylloc.first_line, nombre(t), yytext);
        if (con_texto) free(yylval.texto);
    }
    fclose(yyin);
    return num_errores ? 1 : 0;
}
'''

def main():
    for tool in ("bison", "flex", "gcc"):
        if shutil.which(tool) is None:
            sys.exit(f"Falta {tool}; instale gcc, flex y bison antes de ejecutar.")
    with TemporaryDirectory(prefix="e1_tokens_") as temp:
        d = Path(temp)
        for name in ("minilang.y", "minilang.l", "comun.h", "ast.h"):
            shutil.copy2(SRC / name, d / name)
        (d / "driver.c").write_text(driver, encoding="utf-8")
        for cmd in (
            ["bison", "-d", "minilang.y"],
            ["flex", "minilang.l"],
            ["gcc", "-Wall", "-o", "tokens", "lex.yy.c", "driver.c"],
        ):
            subprocess.run(cmd, cwd=d, check=True)
        result = subprocess.run([str(d / "tokens"), str(INPUT)], cwd=d, text=True, capture_output=True)
        print(result.stdout, end="")
        if result.stderr:
            print(result.stderr, file=sys.stderr, end="")
        actual = result.stdout.splitlines()
        if result.returncode != 0 or actual != expected:
            import difflib
            print("\n".join(difflib.unified_diff(expected, actual, fromfile="esperado", tofile="obtenido")), file=sys.stderr)
            sys.exit("ERROR: la prueba no coincide")
        print(f"OK: {len(expected)} tokens, sin errores léxicos y con líneas y valores correctos.")

if __name__ == "__main__":
    main()
