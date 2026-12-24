/* tabla.c · Tabla de símbolos: una pila de ámbitos; cada ámbito es una lista enlazada.
   AVANCE 2 (Semana 13). Completen las funciones marcadas con COMPLETAR (vean tabla.h). */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "comun.h"
#include "tabla.h"

#define MAX_NIVELES 64
static Simbolo *ambitos[MAX_NIVELES];   /* ambitos[k] = lista de símbolos del nivel k */
static int nivel = 0;
static Simbolo *todos = NULL, *ultimo = NULL;   /* todos los símbolos en orden de declaración (campo sig_todos) */
static Simbolo *procs = NULL;                   /* procedimientos (solo Grupo 4) */

/* Cuántas declaraciones de ese nombre hubo ya en todo el programa: sirve para el nombre único en el TAC. */
static int veces(const char *nombre) {
    int n = 0;
    for (Simbolo *s = todos; s; s = s->sig_todos) if (!s->es_proc && strcmp(s->nombre, nombre) == 0) n++;
    return n;
}

static void registrar(Simbolo *s) {
    if (ultimo) ultimo->sig_todos = s; else todos = s;
    ultimo = s;
}

void ts_abrir_ambito(void) { ambitos[++nivel] = NULL; }

void ts_cerrar_ambito(void) { nivel--; }

Simbolo *ts_declarar(const char *nombre, const char *tipo, int linea) {
    /* Solo hay redeclaración si el nombre pertenece al mismo ámbito. */
    for (Simbolo *s = ambitos[nivel]; s; s = s->sig)
        if (strcmp(s->nombre, nombre) == 0) return NULL;

    int numero = veces(nombre) + 1;
    Simbolo *s = calloc(1, sizeof *s);
    if (!s) { perror("calloc"); exit(EXIT_FAILURE); }
    s->nombre = copiar(nombre);
    s->tipo = copiar(tipo);
    s->nombre_tac = numero == 1 ? copiar(nombre) : formato("%s@%d", nombre, numero);
    s->linea = linea;
    s->nivel = nivel;
    s->sig = ambitos[nivel];
    ambitos[nivel] = s;
    registrar(s);
    return s;
}

Simbolo *ts_buscar(const char *nombre) {
    for (int i = nivel; i >= 0; --i)
        for (Simbolo *s = ambitos[i]; s; s = s->sig)
            if (strcmp(s->nombre, nombre) == 0) return s;
    return NULL;
}

Simbolo *ts_declarar_proc(const char *nombre, int linea) {
    if (ts_buscar_proc(nombre)) return NULL;
    Simbolo *s = calloc(1, sizeof(Simbolo));
    s->nombre = copiar(nombre); s->tipo = "procedimiento"; s->nombre_tac = copiar(nombre);
    s->linea = linea; s->es_proc = 1;
    s->sig = procs; procs = s;
    registrar(s);
    return s;
}

Simbolo *ts_buscar_proc(const char *nombre) {
    for (Simbolo *s = procs; s; s = s->sig) if (strcmp(s->nombre, nombre) == 0) return s;
    return NULL;
}

void ts_imprimir(void) {
    printf("NOMBRE         TIPO           NIVEL  LÍNEA  NOMBRE EN TAC\n");
    for (Simbolo *s = todos; s; s = s->sig_todos) {
        char tipo[48];
        if (s->es_arreglo) snprintf(tipo, sizeof tipo, "%s[%d]", s->tipo, s->tamano);
        else snprintf(tipo, sizeof tipo, "%s", s->tipo);
        printf("%-14s %-14s %-6d %-6d %s\n", s->nombre, tipo, s->nivel, s->linea, s->nombre_tac);
    }
}
