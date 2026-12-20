## Nicolás Bohorquez

### Actividades realizadas

- Implementación de las 13 palabras reservadas faltantes.
- Implementación de los seis operadores dobles y los 18
  operadores simples y delimitadores.
- Elaboración del plan de trabajo del Grupo 2.
- Desarrollo de las pruebas de reconocimiento de tokens.

### Resultados

Se realizó la compilación del proyecto utilizando GCC,
Flex y Bison en Ubuntu mediante WSL. La compilación
finalizó correctamente, aunque se presentaron advertencias
relacionadas con las fases pendientes del compilador.

Se ejecutó la prueba automática del analizador léxico,
obteniendo el reconocimiento correcto de 75 tokens,
sin errores léxicos y con sus respectivos valores
semánticos y números de línea.

### Commits

- `17bd282`: Implementación de palabras reservadas y operadores.
- `41f4ca7`: Plan del equipo y pruebas de reconocimiento.

### Uso de inteligencia artificial

Utilicé ChatGPT como apoyo para revisar la especificación y desarrollar las pruebas.
Posteriormente, compilé el proyecto y comprobé
personalmente su funcionamiento.

## Jorge Guala

### Actividades realizadas
- Revisión de `ESPECIFICACION.md`, `src/minilang.y`, `src/comun.h` y `src/main.c` para validar los tokens (`ID`, `NUM`, `CAD`) y la función `copiar()`.
- Verificación de las reglas ya existentes en `src/minilang.l` para identificadores (`{LETRA}({LETRA}|{DIGITO}|_)*`, sin `_` inicial) y números enteros/reales (`{DIGITO}+("."{DIGITO}+)?`, ambos como `NUM` y sin signo negativo).
- Implementación de la regla léxica para cadenas válidas en una sola línea (`\"[^"\n]*\"`), devolviendo el token `CAD` y conservando las comillas mediante `yylval.texto = copiar(yytext);`.

### Archivos modificados / creados
- `src/minilang.l` (modificado: se agregó la regla de cadenas válidas y se mantuvieron intactos los bloques `COMPLETAR`).
- `pruebas/propias/e1_literales.ml` (creado).

### Pruebas ejecutadas
- Compilación del proyecto base con `make -C src` para comprobar la generación de Flex/Bison y el enlazado en C.
- Preparación de `pruebas/propias/e1_literales.ml` para la validación integral una vez integradas las ramas de palabras reservadas, operadores y cadenas sin cerrar.

### Uso de inteligencia artificial
- Se utilizó un asistente de IA (Gemini) como apoyo para: confirmar la expresión regular de cadenas válidas en Flex y comprender el flujo del compilador (Flex → Bison → AST).
