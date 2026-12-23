---
title: "Progetto Lanterna: le avventure di Zork, finalmente in italiano"
layout: post
date: '2026-12-24 00:05:00'
description: "Zork I e Zork II tradotti in italiano e giocabili gratis nel browser o come app, con un parser che capisce l'italiano, la mappa che si disegna da sola e le illustrazioni dei luoghi in stile Amiga. Com'è nato il Progetto Lanterna e come l'abbiamo costruito."
intro: "Nel 2025 Microsoft ha pubblicato i sorgenti originali della trilogia di Zork con licenza MIT. Per chi in Italia ci aveva giocato col dizionario accanto alla tastiera, o non ci aveva giocato affatto perché era tutto in inglese, era l'occasione che aspettavamo da quarant'anni: tradurre il gioco dall'interno, riga per riga, e farlo ripartire in italiano."
social:
  default: |-
    Negli anni '80 i videogiochi potevano essere fatti di sole parole. Il gioco ti diceva dove eri, tu scrivevi cosa fare. In Italia, però, quelle parole erano in inglese, e si giocava col dizionario aperto.

    Nel 2025 Microsoft ha liberato i sorgenti di Zork. Così è nato il Progetto Lanterna: Zork I e Zork II in italiano, con un parser che capisce "apri la cassetta" o "prendilo", una mappa che si disegna da sola e un'illustrazione per ogni luogo, in stile Amiga. Si gioca gratis dal browser.

    Voi ci avete giocato, allora? In inglese, o non ci avete giocato proprio?
  threads: "Nel 2025 Microsoft ha liberato i sorgenti di Zork. Ne è nato il Progetto Lanterna: Zork I e II in italiano, con un parser che capisce come scriviamo noi, la mappa automatica e le illustrazioni in stile Amiga. Si gioca gratis dal browser. Voi ci avete giocato, allora, col dizionario accanto?"
image: "/static/assets/img/blog/progetto-lanterna/copertina-facebook.jpg"
lang: it_IT
categories:
- Progetti Personali
keywords: progetto lanterna, zork, zork in italiano, zork italiano, avventure testuali, avventura testuale in italiano, interactive fiction, infocom, zork i, zork ii, z-machine, rust, webassembly, claude code
tags:
- zork
- avventure testuali
- traduzione
- retrogaming
- claude-code
- ia
- open-source
- rust
permalink: "/it/blog/progetti-personali/:title/"
redirect_from: "/blog/progetti-personali/progetto-lanterna-zork-in-italiano/"
translation_key: progetto-lanterna
related:
- /it/blog/fuori-ufficio/la-traduzione-di-morrowind-e-bloodmoon/
icon: fa-fire
---

C'è stato un tempo in cui un videogioco poteva essere fatto di sole parole. Il gioco ti raccontava dove ti trovavi, tu scrivevi cosa fare, e tutto il resto lo disegnava la fantasia. Zork, uscito per i computer di casa fra il 1980 e il 1982 in tre capitoli, è il capostipite di quel mondo: una casa bianca ai margini di una foresta, una botola sotto un tappeto e, sotto, un intero impero sotterraneo da esplorare.

In Italia, però, quelle parole erano in inglese. Chi ci giocava lo faceva con il dizionario aperto accanto alla tastiera, provando verbi a caso finché il gioco non capiva, e certi enigmi restavano fermi per settimane solo perché mancava la parola giusta. Il [Progetto Lanterna](https://progettolanterna.com/) nasce per restituire quei giochi a chi non ha mai potuto goderseli fino in fondo, e per farli scoprire a chi allora non c'era.

<img class="post-image" src="{{ '/static/assets/img/blog/progetto-lanterna/cover.png' | relative_url }}" alt="A ovest della casa, il primo luogo di Zork I, in pixel art a 32 colori: un prato verde davanti alla casa bianca con le persiane scure e la porta d'ingresso sbarrata da assi, la cassetta delle lettere in primo piano a sinistra e la foresta tutto intorno">

* TOC
{:toc}

## Perché adesso

Tradurre un gioco del genere senza i sorgenti è un lavoro da archeologi: si possono cambiare le frasi dentro il file del gioco, ma non la logica, e un'avventura testuale tradotta a metà, che risponde in italiano ma capisce solo l'inglese, non serve a nessuno.

Nel 2025 Microsoft, che oggi possiede il catalogo Infocom, ha pubblicato i sorgenti originali di Zork I, II e III con licenza MIT. Sono scritti in ZIL, il linguaggio che usavano i programmatori di Infocom, e grazie a ZILF, un compilatore moderno fatto da appassionati, si possono ricompilare. Questo significa poter tradurre il gioco dall'interno: i testi, ma anche il vocabolario e il parser, cioè la parte del programma che legge quello che scrivi e cerca di capirlo.

Non è la prima volta che mi metto a tradurre un gioco. Più di vent'anni fa avevo collaborato alla [traduzione italiana di Morrowind]({{ '/it/blog/fuori-ufficio/la-traduzione-di-morrowind-e-bloodmoon/' | relative_url }}) dell'ITP, cominciando proprio dal tutorial. Allora si lavorava a mano, file per file. Questa volta avevo accanto Claude Code.

## Ricompilare prima di tradurre

Il lavoro è cominciato all'inizio di dicembre, e il primo passo non ha avuto niente a che fare con l'italiano. Prima di cambiare una sola parola volevo essere sicuro di poter ricompilare i tre giochi e ottenere esattamente i giochi del 1980.

Per giocarci serviva anche un interprete, il programma che esegue i giochi Infocom. Quelli che esistono vanno benissimo, ma ne abbiamo scritto uno da zero in Rust, senza dipendenze esterne, per poterlo controllare in ogni dettaglio e farlo girare ovunque: da terminale, nel browser grazie a WebAssembly e come app. Sul browser pesa circa 124 KB.

Con l'interprete pronto, i tre Zork ricompilati ripartono e si comportano come gli originali. Per Zork I e Zork II abbiamo scritto la soluzione completa, una partita da 350 e da 400 punti, che viene rigiocata dall'inizio alla fine dopo ogni modifica: se una risposta cambia rispetto all'originale, il test lo segnala. Lungo la strada è saltato fuori anche un piccolo errore nel sorgente di Infocom di Zork II, che il vecchio compilatore lasciava passare senza dire niente.

## Un parser che capisce l'italiano

Tradurre i testi è metà del lavoro. L'altra metà, quella che rende il gioco davvero giocabile, è fargli capire come scriviamo noi. L'inglese di Zork è comodo per un parser: "take lamp", "open mailbox", verbo e oggetto. L'italiano no:

1. ci sono gli articoli e le preposizioni articolate: *nel*, *sul*, *dalla*, *col*;
2. ci sono gli apostrofi, come in *l'ascia*, e gli accenti, che sulla tastiera spesso si dimenticano;
3. lo stesso verbo può arrivare all'imperativo, all'infinito o in prima persona: *prendi*, *prendere*, *prendo*;
4. i pronomi si attaccano ai verbi, come in *prendilo*, *accendila* o *dammi*.

Il gioco ora capisce tutto questo, e intanto continua ad accettare i comandi in inglese, per chi ce li ha nelle dita da quarant'anni. La soluzione completa di Zork I esiste anche con i comandi in italiano, mescolando apposta imperativi, infiniti e prime persone, e deve dare le stesse identiche risposte di quella inglese.

Per i nomi propri abbiamo seguito quelli che i giocatori italiani conoscevano già dal manuale dell'epoca: il tiranno che finanziò la diga resta Lord Stoltonio Testapiatta l'Eccessivo, e a est del canyon si alzano i Monti Testapiatta.

<img class="post-image" src="{{ '/static/assets/img/blog/progetto-lanterna/partita.jpg' | relative_url }}" alt="Una partita a Zork I sul sito del Progetto Lanterna, tema MS-DOS: a sinistra i comandi in italiano, apri la cassetta, nord, est, apri la finestra, entra, prendi il sacchetto, con le risposte del gioco fino alla descrizione della cucina; a destra l'illustrazione della cucina della casa bianca e, sotto, la mappa disegnata automaticamente con i quattro luoghi visitati">

## Nel browser, sul telefono, anche senza rete

L'8 dicembre il sito è andato online, e Zork I si gioca direttamente dal browser: non c'è niente da installare, parte in un attimo e funziona anche senza connessione. Sul telefono e sul tablet si può installare come un'app.

Già che c'eravamo, abbiamo aggiunto qualche comodità che negli anni Ottanta non avevamo:

- una **mappa** che si disegna da sola mentre esplori, e che viene salvata insieme alla partita;
- i **suggerimenti**, scritti da noi, che compaiono solo per i luoghi che hai già visitato e danno un indizio alla volta, per non rovinarti l'enigma;
- i **salvataggi** nel browser, oppure in un file da riprendere su un altro computer;
- i **temi d'epoca**: fosforo verde, ambra, carta da telescrivente, e poi Amiga, Commodore 64, MS-DOS e ZX Spectrum, ognuno con il titolo del gioco disegnato come l'avrebbe mostrato quella macchina.

## Un'immagine per ogni luogo

Gli Zork originali non avevano grafica, e restano giocabili a solo testo: basta un pulsante per nascondere le immagini. Ma un'illustrazione per ogni luogo, nello stile dei computer di quegli anni, mi sembrava il modo giusto per invogliare anche chi non ha mai giocato a un'avventura testuale.

Ogni immagine è originale, creata apposta per il progetto a partire dalla descrizione del luogo nel gioco: niente immagini prese da siti di stock, dalle confezioni originali o da altri giochi. Un nostro script, poi, la riduce a 320×180 punti con la tavolozza di colori di una macchina dell'epoca. Nei luoghi bui si vede solo quello che illumina la lanterna, e se la lanterna è spenta non si vede niente. Per Zork I sono 78 illustrazioni, che coprono tutti i 110 luoghi del gioco: dove due luoghi sono uguali, come le stanze del labirinto o i tratti di foresta, l'immagine è la stessa.

All'inizio le immagini usavano i 16 colori fissi di una scheda EGA, quella dei PC dei primi anni '80, con tanta retinatura. Il 19 dicembre sono passate allo stile dell'Amiga: ogni immagine sceglie i suoi 32 colori fra i 4096 della macchina, come facevano i grafici dell'epoca. La differenza si vede subito, qui sotto con le cascate di Aragain, prima e dopo.

<img class="post-image" src="{{ '/static/assets/img/blog/progetto-lanterna/ega-amiga.png' | relative_url }}" alt="Le cascate di Aragain di Zork I in due versioni affiancate: a sinistra a 16 colori EGA, con cielo e acqua fatti di puntini e una forte retinatura; a destra a 32 colori in stile Amiga, con l'arcobaleno sopra la cascata, la roccia arancione del canyon e l'acqua azzurra molto più morbidi">

Il risultato si vede soprattutto sottoterra: la roccia delle caverne, il legno della casa, l'acqua del fiume e la luce della lanterna sono più morbidi e più leggibili.

<img class="post-image" src="{{ '/static/assets/img/blog/progetto-lanterna/galleria.png' | relative_url }}" alt="Quattro illustrazioni di Zork I a 32 colori: il soggiorno della casa bianca con la porta sbarrata da assi, la vetrina dei trofei e il tappeto; la diga di Testapiatta in una caverna immensa illuminata da lampioni; l'ingresso degli Inferi, un portale di pietra con il cancello aperto e gli spiriti che fluttuano dentro; l'arcobaleno che si attraversa a piedi sopra le cascate">

<img class="post-image" src="{{ '/static/assets/img/blog/progetto-lanterna/egypt-room.png' | relative_url }}" alt="La stanza egizia di Zork I a 32 colori: una sala di pietra con le pareti coperte di pitture egizie, una scala che sale sulla sinistra e la luce calda della lanterna sul pavimento a lastre">

## Zork II, e poi Zork III

<img class="post-image" src="{{ '/static/assets/img/blog/progetto-lanterna/zork2-titolo.png' | relative_url }}" alt="Il titolo di Zork II in pixel art: ZORK II in grandi lettere d'oro scolpite su un cielo blu notte stellato, sotto Lo Stregone di Frobozz e In italiano, poi la lanterna accesa con progettolanterna.com e Gioca gratis nel browser, il tutto in una cornice blu e oro">

Il 16 dicembre è arrivato Zork II, *Lo Stregone di Frobozz*, tradotto per intero e completabile a 400 punti su 400. Lo Stregone ha dato parecchio da fare: i suoi incantesimi cominciano tutti con la F, e così dovevano restare anche in italiano. Sono diventati Fifa, Frana, Fluttua, Fiammifugo e compagnia, e se ne impari qualcuno puoi provare a pronunciarlo tu. Le sfere magiche sono rimaste *palantir*, perché il nome rimanda subito al Signore degli Anelli ed era un peccato perderlo.

Le illustrazioni di Zork II sono in lavorazione, questa volta a 64 colori, e non sono ancora nel gioco. Queste sono le prime, tutte dalla zona iniziale: l'interno del tumulo da cui comincia l'avventura, il ponte di assi sopra il torrente, la grande caverna e il guado.

<img class="post-image" src="{{ '/static/assets/img/blog/progetto-lanterna/zork2-galleria.png' | relative_url }}" alt="Quattro illustrazioni di Zork II a 64 colori: l'interno di un tumulo di grandi lastre di pietra con un passaggio verdastro in fondo; un ponte di assi e corde sopra un crepaccio in una caverna azzurrina; una grande caverna piena di stalattiti e stalagmiti, con riflessi turchesi sulla volta; un guado di pietre piatte in un torrente, davanti a un ingresso di pietra">

Poi toccherà a Zork III, *Il Signore del Sotterraneo*, che chiuderà la trilogia.

## Cosa ha fatto Claude, cosa ho fatto io

Il metodo è lo stesso degli altri progetti. Claude Code ha scritto l'interprete, il parser italiano e il sito, ha fatto la prima traduzione dei testi, ha scritto le soluzioni e i test, e ogni volta mi ha portato le scelte da fare. Io ho giocato, ho riletto, ho deciso.

Le decisioni, in un lavoro del genere, sono tantissime e quasi mai tecniche. Come si traduce un gioco di parole che in inglese funziona e in italiano no? I nomi degli incantesimi devono restare in inglese o diventare italiani?

Il progetto è amatoriale, senza scopo di lucro e non affiliato a Microsoft, Activision o Infocom. Il codice, come i sorgenti originali, è con licenza MIT, ed è [su GitHub](https://github.com/progetto-lanterna/progetto-lanterna).

## Passa la lanterna

Se avete giocato a Zork allora, mi piacerebbe sapere com'era: in inglese col dizionario, con le mappe disegnate a mano sul quaderno, con un amico che aveva già finito il gioco e non voleva dirvi niente? E se non ci avete mai giocato, provate ad [aprire la cassetta delle lettere](https://progettolanterna.com/zork1/) e ditemi dove vi siete persi. Le avventure testuali si sono sempre giocate così, insieme, scambiandosi dritte. Sulla [pagina Facebook](https://www.facebook.com/progettolanterna) del progetto ci trovate le novità, e il posto giusto per raccontare la vostra partita.
