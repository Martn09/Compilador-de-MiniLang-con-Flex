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

## Ismael Heredia

### Actividades realizadas

- Implementación del reconocimiento de comentarios multilínea
  mediante estados exclusivos de Flex.
- Implementación de la detección de comentarios y cadenas sin cerrar.
- Verificación del reconocimiento de caracteres no válidos y del
  conteo correcto de líneas.
- Desarrollo de cuatro pruebas propias para comprobar el
  funcionamiento de las reglas implementadas.

### Resultados

Se realizó la compilación del proyecto utilizando GCC, Flex
y Bison en Ubuntu mediante WSL.

Se ejecutaron las cuatro pruebas propias,
obteniendo los resultados esperados en cada una. En este sentido,
se comprobó que el analizador léxico descarta correctamente
los comentarios, detecta los errores léxicos e informa el número
de línea correspondiente, sin interrumpir el reconocimiento
de los caracteres que siguen.

### Commits

- `418e263`: Implementación de comentarios multilínea y pruebas
  de errores léxicos.

### Uso de IA

ChatGPT como herramienta de apoyo para la comprensión del código y fuente secundaria de consulta.

### Semana 12

#### Actividades realizadas

- Implementación de las reglas gramaticales correspondientes a las estructuras de control en  src/minilang.y.
- Implementación de los condicionales si, sino y sino si, así como también la estructura repetitiva mientras.
- Implementación del reconocimiento de bloques vacíos y anidados.
- Construcción de los nodos correspondientes a las estructuras de control dentro del árbol sintáctico abstracto.
- Incorporación de una prueba propia para corroborar el funcionamiento de las reglas que se realizaron. 

#### Resultados

Se construyeron las reglas gramaticales para las estructuras de control. En este sentido, ahora la gramática puede representar condicionales, ciclos y bloques de sentencias, también el anidamiento de estas.

#### Commits

- 9066f9d: Implementación de bloques, condicionales y ciclos anidados.
- 076ce39: Incorporación de la prueba propia.
- 29321eb: Integración de los cambios a la rama principal.

#### Uso de IA

Se utilizó la herramienta de ChatGPT como herramienta de apoyo para la comprensión y búsqueda de información teórica de las reglas gramaticales y la verificación del código realizado.

## Martín Roca

### Actividades realizadas

- Verificación de la integración entre el analizador léxico y el sintáctico.
- Reconocimiento de cadenas y comentarios multilínea.
- Ajuste mínimo para aceptar la sentencia de impresión en el analizador sintáctico.

### Resultados

La prueba de errores léxicos dejó de detenerse en la sentencia de impresión y reportó los dos errores esperados en las líneas 1 y 3.

### Commits

- `27b0fd6`: Actualización del analizador léxico.
- `80c30e1`: Ajuste en el analizador sintáctico.

### Uso de IA

Gemini como apoyo para revisar la integración entre Flex y Bison y los ajustes realizados.

### Semana 12

#### Actividades realizadas

- Elaboración de pruebas propias para la etapa E2: un programa válido y un programa con errores sintácticos.
- Incorporación de la recuperación de errores por sentencia en el analizador sintáctico.
- Integración de las partes del grupo y verificación de que la gramática no tenga conflictos.

#### Resultados

Las pruebas se ejecutaron correctamente y el analizador reportó cada error con su línea, sin detenerse en el primero. [Confirmen esto antes de entregar]

#### Commits

- `60e7fa9`: Pruebas propias de E2.

#### Uso de IA

ChatGPT y Claude como apoyo para entender la recuperación de errores en Bison y revisar las pruebas.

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

### Commits

- `d2a4772`: Completar literales y verificar identificadores.
- `0019ebc`: Complementación de la bitácora.

### Uso de inteligencia artificial

- Se utilizó un asistente de IA (Gemini) como apoyo para: confirmar la expresión regular de cadenas válidas en Flex y comprender el flujo del compilador (Flex → Bison → AST).
