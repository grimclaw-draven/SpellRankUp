# SpellRankUp

[English](../README.md) · [Deutsch](de.md) · [Français](fr.md) · [Español](es.md) · [Português](pt-BR.md) · [Italiano](it.md) · [Русский](ru.md) · [한국어](ko.md) · [简体中文](zh-CN.md) · [繁體中文](zh-TW.md)

Hai appreso un nuovo grado di un incantesimo? SpellRankUp lo mette subito sulle tue barre delle azioni – su ogni pulsante dove c’era il grado precedente.

Ti mostra anche quali gradi ti aspettano dall’istruttore: in una pagina dedicata del libro degli incantesimi, con livelli e prezzi, per tutte le classi.

Per **WoW Forever**, nella lingua del tuo client di gioco.

## Come funziona

- Quando apprendi un grado superiore (salita di livello o istruttore), ogni pulsante con un grado inferiore dello stesso incantesimo riceve il nuovo grado.
- Come quando si apprende un nuovo incantesimo: l’icona appare dall’istruttore (o al centro dello schermo), vola fino al pulsante e lo fa illuminare.
- Nient’altro viene toccato: altri incantesimi e oggetti restano dove sono, le macro solo se lo attivi (vedi sotto). Un grado inferiore messo di proposito resta finché non apprendi un nuovo grado di quell’incantesimo, o per sempre se lo tieni (vedi sotto).
- In combattimento, i pulsanti vengono aggiornati subito dopo il combattimento.
- **Controlla le barre**: `/spellrankup check` (o l’ingranaggio nella pagina "Gradi dall’istruttore") elenca ogni pulsante che ha ancora un grado vecchio. Clic sinistro lo sostituisce, clic destro lo tiene: i gradi tenuti non vengono mai sostituiti, nemmeno quando apprendi un nuovo grado. `/spellrankup fix` li sostituisce tutti in una volta.
- **Maiusc + rotellina** su un pulsante delle azioni passa da un grado conosciuto all’altro (non in combattimento), comodo per usare gradi inferiori. Per tenere un grado inferiore quando ne impari uno nuovo, fai clic destro su di esso nella finestra di controllo. Su un pulsante di macro cambia il grado scritto nella macro. Sopra il pulsante compare una piccola freccia con il nuovo grado.
- **Macro** (disattivo di base; ingranaggio o `/spellrankup macro`): `Dardo di Gelo(Grado 3)` passa al nuovo grado quando lo apprendi. `/spellrankup undo` annulla l’ultima modifica.

## Dall’istruttore

- Il libro degli incantesimi segnala ogni incantesimo il cui grado successivo ti aspetta dall’istruttore: brilla, con una freccia verde di salita di livello.
- I tooltip degli incantesimi nel libro e sulle barre delle azioni mostrano il **grado successivo** con livello e prezzo, oppure "Grado più alto".
- Una scheda del libro degli incantesimi apre una pagina propria, **"Gradi dall’istruttore"**: una linea temporale di tutti i livelli con ciò che hai appreso, ciò che puoi apprendere ora e ciò che arriverà dopo, con il prezzo per livello. La linea è verde fino ai livelli raggiunti e si riempie di giallo con i tuoi PE verso il successivo. Se ciò che puoi apprendere copre più livelli, in alto compare il totale. I nuovi incantesimi sono contrassegnati con **"Nuovo"**, i livelli si possono comprimere.
- La pagina mostra il tuo oro: i prezzi che non puoi ancora permetterti sono in rosso, e passando su un livello vedi il totale fino a lì. L’ingranaggio apre le impostazioni.
- I gradi che puoi apprendere ora mostrano un **confronto prima/dopo** con il tuo grado attuale, con un’icona per ciò che aumenta (spada = danni, croce = cure, scudo = assorbimento, altrimenti una freccia) e una goccia per il costo (ad es. +18 % / +12 %); il tooltip lo spiega.
- Durante lo scorrimento **"Appresi"** resta sempre in alto e **"Non apprendere"** in basso; un clic mostra o nasconde le voci. Clic destro su un grado: non apprendere / apprendi di nuovo. Trascina i gradi appresi sulle barre delle azioni, come nelle normali pagine del libro (non in combattimento).
- La scheda mostra quanti gradi ti aspettano. Finché c’è qualcosa da apprendere, sul pulsante del libro degli incantesimi nella barra dei menu compare un’icona di notifica. Quando sali di livello, la chat mostra le novità dall’istruttore.
- **"Non apprendere"** per personaggio, con clic destro sulla pagina o dall’istruttore (indicato nel suggerimento): l’incantesimo non conta più e scompare dall’elenco dell’istruttore (la scheda **"Nascosti"** dell’istruttore li mostra) – niente oro speso per sbaglio.
- La finestra dell’istruttore mostra solo il **grado più basso non appreso** di ogni incantesimo; un pulsante sulla riga espande sotto i gradi superiori. Entrambe le funzioni sono disponibili anche dall’**istruttore delle mascotte**.
- Anche le abilità delle mascotte del tuo cacciatore compaiono nella pagina del libro insieme agli incantesimi normali. Per gli stregoni sono elencati anche i **grimori** dei demoni. Evoca ogni demone una volta, così l’addon vede cosa conosce già.
- **Non serve visitare prima un istruttore**: sono inclusi i livelli di tutte le classi e i prezzi di quasi tutti i gradi (senza sconti di reputazione). Quando un istruttore o un mercante ti mostra il prezzo reale, viene usato quello. I gradi ottenuti automaticamente salendo di livello non compaiono mai come visita all’istruttore.

## Comandi

`/spellrankup on` · `/spellrankup off` · `/spellrankup` (stato) · `/spellrankup anim` (animazione sì/no) · `/spellrankup macro` (macro sì/no) · `/spellrankup wheel` (rotellina sì/no) · `/spellrankup check` (controlla barre) · `/spellrankup fix` (sostituisci tutti i gradi vecchi) · `/spellrankup undo` (annulla modifica macro) · `/spellrankup train` (elenco in chat) – abbreviato: `/sru`
