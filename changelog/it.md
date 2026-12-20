# Changelog

## 1.3.4 – addestramento del famiglio del cacciatore

- Corretto: i cacciatori non potevano addestrare il famiglio ("SpellRankUp è stato bloccato" su "Addestra")
- Addestramento del famiglio: i gradi che il famiglio conosce già sono nascosti, gli altri raggruppati

## 1.3.3 – grado della professione dall'istruttore

- Corretto: il grado della professione (ad es. Alchimista Apprendista) in alto dall'istruttore di professione mancava se quanto già appreso era nascosto

## 1.3.2 – elenco dell’istruttore dopo l’apprendimento

- Corretto: dopo aver appreso un grado da un istruttore, alcune righe potevano mostrare «Sconosciuto» finché la finestra non veniva riaperta; gli istruttori di professione non vengono più modificati

## 1.3.1 – icona di confronto per i danni Sacri

- Corretto: nel client tedesco gli incantesimi con danni Sacri, come Consacrazione, mostravano l’icona della cura

## 1.3.0 – barre, macro e confronti

- Nuovo: la finestra "Controlla barre" (ingranaggio sulla pagina del libro o `/spellrankup check`) elenca i gradi vecchi sulle tue barre – clic sinistro sostituisce, clic destro tiene un grado, "Sostituisci tutti" (`/spellrankup fix`)
- Nuovo: Maiusc + rotellina su un pulsante delle azioni passa da un grado conosciuto all’altro – anche sui pulsanti di macro – con una piccola animazione a freccia
- Nuovo: a scelta, i nuovi gradi sostituiscono anche quelli vecchi nelle tue macro (disattivato di base, `/spellrankup undo` li ripristina)
- Nuovo: i gradi che puoi apprendere ora mostrano un confronto prima/dopo con icone per danni, cure, scudo e costo
- Nuovo: i tooltip degli incantesimi mostrano il grado successivo con livello e prezzo, anche sui pulsanti delle azioni e di macro
- Nuovo: il tuo oro sulla pagina del libro – i prezzi che non puoi permetterti sono in rosso; l’ingranaggio apre le impostazioni
- Corretto: un nuovo grado viene sostituito anche se il gioco fornisce il testo del grado con un attimo di ritardo

## 1.2.1 – il libro ricorda la pagina

- Corretto: se la pagina "Gradi dall’istruttore" era l’ultima aperta, il libro degli incantesimi si riapre lì, come con le schede di Blizzard

## 1.2.0 – gradi dall’istruttore

- Nuova scheda nel libro degli incantesimi con una pagina propria: tutti i gradi per livello con i prezzi, una linea temporale con i tuoi PE e gli incantesimi appresi e non desiderati
- Sono inclusi i livelli delle nove classi e quasi tutti i prezzi: non serve visitare prima un istruttore
- Con le abilità delle mascotte del cacciatore e i grimori dello stregone
- "Non apprendere" per personaggio con clic destro; dall’istruttore questi incantesimi passano nella scheda "Nascosti" e non vengono appresi per sbaglio
- L’istruttore e quello delle mascotte mostrano solo il grado più basso non appreso; quelli superiori si possono espandere
- Freccia di salita di livello sugli incantesimi del libro, icona di notifica sul pulsante del libro e messaggio in chat quando sali di livello
- Gli incantesimi appresi si possono trascinare dalla nuova pagina alle barre delle azioni; `/spellrankup train` mostra i gradi in chat
- Corretto: il messaggio di combattimento non appare più a ogni cambio di forma e i gradi conosciuti non contano più come appena appresi
- Corretto: l’animazione di volo parte anche quando è il gioco a sostituire il grado

## 1.1.0 – animazione

- Animazione di volo come quando si apprende un nuovo incantesimo: l’icona appare dall’istruttore (o al centro dello schermo), vola fino al pulsante d’azione e lo fa illuminare
- `/spellrankup anim` attiva o disattiva l’animazione

## 1.0.0 – prima versione

- I gradi degli incantesimi appena appresi sostituiscono automaticamente il grado precedente sulle barre delle azioni
- Attende la fine del combattimento; `/spellrankup on|off`
