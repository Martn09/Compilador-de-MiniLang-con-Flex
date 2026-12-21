# Plan de trabajo — Proyecto final MiniLang

## Integrantes

- Nicolás Bohorquez
- Jorge Guala
- Ismael Heredia
- Martín Roca

## Responsabilidades generales

| Archivo | Responsable principal | Apoyo |
|---|---|---|
| `src/minilang.l` | Ismael Heredia | Todo el equipo |
| `src/minilang.y` | Nicolás Bohorquez | Ismael Heredia |
| `src/tabla.c` | Jorge Guala | Ismael Heredia |
| `src/generador.c` | Jorge Guala | Nicolás Bohorquez e Ismael Heredia |
| `src/optimizador.c` | Martín Roca | Ismael Heredia |

## Extensión del grupo

- Grupo: G2.
- Extensión: arreglos de una dimensión.
- Coordinador: Ismael Heredia.
- Apoyo: todo el equipo.

La extensión contempla la declaración de arreglos, el acceso a sus elementos y la asignación mediante índices enteros. En el E1 nos limitamos a reconocer los tokens necesarios, incluidos los corchetes. La implementación sintáctica y semántica se realizará en los siguientes entregables.

## Responsabilidades del E1 (semana 11)

| Integrante | Actividad |
|---|---|
| Nicolás Bohorquez | Palabras reservadas, operadores, delimitadores, pruebas de tokens y plan. |
| Jorge Guala | Identificadores, números, cadenas válidas y pruebas de literales. |
| Ismael Heredia | Comentarios, errores léxicos, pruebas y captura oficial. |
| Martín Roca | Repositorio, integración con Bison, bitácora y entrega. |

## Metodología de trabajo

Cada integrante trabajará en una rama independiente y registrará sus cambios mediante commits. Antes de integrar, revisaremos que las reglas del analizador léxico respeten la especificación y que el código compile. Martín coordinará la integración y el equipo realizará las pruebas finales. Registraremos en la bitácora las actividades, los commits y el uso de inteligencia artificial.
