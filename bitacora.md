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

## Martín Eduardo Roca Mena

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
