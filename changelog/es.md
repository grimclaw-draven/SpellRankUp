# Changelog

## 1.3.4 – adiestramiento de mascotas del cazador

- Corregido: los cazadores no podían adiestrar a su mascota («SpellRankUp ha sido bloqueado» al pulsar «Entrenar»)
- Adiestramiento de mascotas: los rangos que tu mascota ya conoce se ocultan y el resto se agrupa

## 1.3.3 – rango de profesión en el instructor

- Corregido: el rango de profesión (p. ej. Alquimista oficial) arriba en el instructor de profesión faltaba cuando se ocultaba lo ya aprendido

## 1.3.2 – lista del instructor tras aprender

- Corregido: tras aprender un rango con un instructor, algunas filas podían mostrar «Desconocido» hasta volver a abrir la ventana; los instructores de profesión ya no se modifican

## 1.3.1 – icono de comparación con daño Sagrado

- Corregido: en el cliente alemán, los hechizos de daño Sagrado como Consagración mostraban el icono de sanación

## 1.3.0 – barras, macros y comparaciones

- Nuevo: la ventana «Revisar barras» (engranaje en la página del libro o `/spellrankup check`) muestra los rangos antiguos de tus barras: clic izquierdo sustituye, clic derecho conserva un rango, «Sustituir todo» (`/spellrankup fix`)
- Nuevo: Mayús + rueda sobre un botón de acción cambia entre tus rangos, también en botones de macro, con una pequeña animación de flecha
- Nuevo: opcionalmente, los rangos nuevos también sustituyen a los antiguos en tus macros (desactivado por defecto, `/spellrankup undo` los restaura)
- Nuevo: los rangos que puedes aprender ahora muestran una comparación antes/después con iconos de daño, sanación, escudo y coste
- Nuevo: los tooltips de hechizos muestran el siguiente rango con nivel y precio, también en botones de acción y de macro
- Nuevo: tu oro en la página del libro; los precios que no puedes pagar aparecen en rojo; el engranaje abre las opciones
- Corregido: un rango nuevo se sustituye aunque el juego informe de su texto de rango un momento después

## 1.2.1 – el libro recuerda la página

- Corregido: si la página «Rangos del instructor» fue la última abierta, el libro de hechizos vuelve a abrirse en ella, igual que con las pestañas de Blizzard

## 1.2.0 – rangos del instructor

- Nueva pestaña en el libro de hechizos con su propia página: todos los rangos por nivel con sus precios, una línea de tiempo con tu progreso de XP y los hechizos aprendidos y no deseados
- Se incluyen los niveles de las nueve clases y casi todos los precios: no hace falta visitar antes a un instructor
- Con las habilidades de mascota del cazador y los grimorios del brujo
- «No aprender» por personaje con clic derecho; en el instructor, esos hechizos pasan a la pestaña «Ocultos» y no se aprenden sin querer
- El instructor y el instructor de mascotas solo muestran el rango más bajo sin aprender; los superiores se pueden desplegar
- Flecha de subida de nivel en los hechizos del libro, icono de aviso en el botón del libro y mensaje en el chat al subir de nivel
- Los hechizos aprendidos se pueden arrastrar desde la nueva página a las barras de acción; `/spellrankup train` muestra los rangos en el chat
- Corregido: el mensaje de combate ya no aparece cada vez que cambias de forma, y los rangos conocidos ya no cuentan como recién aprendidos
- Corregido: la animación de vuelo también se muestra cuando el propio juego sustituye el rango

## 1.1.0 – animación

- Animación de vuelo como al aprender un hechizo nuevo: el icono aparece en el instructor (o en el centro de la pantalla), vuela hasta el botón de acción y lo hace brillar
- `/spellrankup anim` activa o desactiva la animación

## 1.0.0 – primera versión

- Los rangos de hechizos recién aprendidos sustituyen automáticamente al rango anterior en tus barras de acción
- Espera a que termine el combate; `/spellrankup on|off`
