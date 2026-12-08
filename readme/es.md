# SpellRankUp

[English](../README.md) · [Deutsch](de.md) · [Français](fr.md) · [Español](es.md) · [Português](pt-BR.md) · [Italiano](it.md) · [Русский](ru.md) · [한국어](ko.md) · [简体中文](zh-CN.md) · [繁體中文](zh-TW.md)

¿Has aprendido un nuevo rango de un hechizo? SpellRankUp lo coloca al instante en tus barras de acción, en cada botón donde estaba el rango anterior.

También te muestra qué rangos te esperan en el instructor: en una página propia del libro de hechizos, con niveles y precios, para todas las clases.

Para **WoW Forever**, en el idioma de tu cliente de juego.

## Cómo funciona

- Cuando aprendes un rango superior (subida de nivel o instructor), cada botón de acción con un rango inferior del mismo hechizo recibe el nuevo rango.
- Como al aprender un hechizo nuevo: el icono aparece en el instructor (o en el centro de la pantalla), vuela hasta el botón y lo hace brillar.
- No se toca nada más: otros hechizos y objetos se quedan donde están, las macros solo si lo activas (ver abajo). Un rango inferior puesto a propósito se mantiene mientras no aprendas un nuevo rango de ese hechizo, o para siempre si lo conservas (ver abajo).
- En combate, los botones se actualizan justo después del combate.
- **Revisar barras**: `/spellrankup check` (o el engranaje en la página «Rangos del instructor») muestra cada botón que aún tiene un rango antiguo. Clic izquierdo lo sustituye, clic derecho lo conserva: los rangos conservados nunca se sustituyen, ni siquiera al aprender un rango nuevo. `/spellrankup fix` los sustituye todos a la vez.
- **Mayús + rueda** sobre un botón de acción cambia entre los rangos que conoces (no en combate), práctico para usar rangos inferiores. Para conservar un rango inferior al aprender uno nuevo, haz clic derecho sobre él en la ventana de revisión. En un botón de macro cambia el rango escrito en la macro. Sobre el botón aparece una pequeña flecha con el nuevo rango.
- **Macros** (desactivado por defecto; engranaje o `/spellrankup macro`): `Descarga de Escarcha(Rango 3)` pasa al rango nuevo al aprenderlo. `/spellrankup undo` deshace el último cambio.

## Con el instructor

- Tu libro de hechizos marca cada hechizo cuyo siguiente rango te espera en el instructor: brilla, con una flecha verde de subida de nivel.
- Las descripciones emergentes de los hechizos en el libro y en tus barras de acción muestran el **siguiente rango** con nivel y precio, o «Rango más alto».
- Una pestaña del libro de hechizos abre su propia página, **«Rangos del instructor»**: una línea de tiempo de todos los niveles con lo que has aprendido, lo que puedes aprender ahora y lo que llegará después, con el precio por nivel. La línea es verde hasta los niveles alcanzados y se llena de amarillo con tu XP hacia el siguiente. Si lo que puedes aprender abarca varios niveles, arriba aparece el total. Los hechizos nuevos llevan la marca **«Nuevo»**, los niveles se pueden contraer.
- La página muestra tu oro: los precios que aún no puedes pagar aparecen en rojo, y al pasar sobre un nivel ves el total hasta ese nivel. El engranaje abre las opciones.
- Los rangos que puedes aprender ahora muestran una **comparación antes/después** con tu rango actual, con un icono para lo que aumenta (espada = daño, cruz = sanación, escudo = absorción, si no una flecha) y una gota para el coste (p. ej. +18 % / +12 %); el tooltip lo detalla.
- Al desplazarte, **«Aprendidos»** siempre queda arriba y **«No aprender»** abajo; un clic muestra u oculta sus entradas. Clic derecho en un rango: no aprender / volver a aprender. Arrastra los rangos aprendidos a tus barras de acción, igual que en las páginas normales del libro (no en combate).
- La pestaña muestra cuántos rangos esperan. Mientras haya algo que aprender, aparece un icono de aviso en el botón del libro de hechizos de la barra de menú. Al subir de nivel, el chat te dice qué hay de nuevo en el instructor.
- **«No aprender»** por personaje, con clic derecho en la página o en el instructor (lo indica la descripción emergente): ese hechizo deja de contar y desaparece de la lista del instructor (la pestaña **«Ocultos»** del instructor los muestra); nada de oro gastado sin querer.
- La ventana del instructor solo muestra el **rango más bajo sin aprender** de cada hechizo; un botón en su fila despliega debajo los rangos superiores. Ambas funciones también están disponibles en el **instructor de mascotas**.
- Las habilidades de mascota de tu cazador también aparecen en la página del libro junto a los hechizos normales. Para los brujos, también aparecen los **grimorios** de los demonios. Invoca a cada demonio una vez para que el addon vea lo que ya sabe.
- **No hace falta visitar antes a un instructor**: se incluyen los niveles de todas las clases y los precios de casi todos los rangos (sin descuentos por reputación). Cuando un instructor o vendedor te muestre el precio real, se usará ese. Los rangos que se obtienen automáticamente al subir de nivel nunca aparecen como visita al instructor.

## Comandos

`/spellrankup on` · `/spellrankup off` · `/spellrankup` (estado) · `/spellrankup anim` (animación sí/no) · `/spellrankup macro` (macros sí/no) · `/spellrankup wheel` (rueda sí/no) · `/spellrankup check` (revisar barras) · `/spellrankup fix` (sustituir todos los rangos antiguos) · `/spellrankup undo` (deshacer cambio de macros) · `/spellrankup train` (lista en el chat) – abreviado: `/sru`
