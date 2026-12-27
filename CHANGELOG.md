# Changelog

Tutte le modifiche rilevanti al sito sono documentate in questo file.

## [2.3.33] - 2026-12-27 — Date vere nella sitemap

Le pagine senza `date` prendevano come `<lastmod>` l'ora della build: col rebuild giornaliero risultavano modificate ogni mattina. I post avevano il difetto opposto, sempre la data di pubblicazione anche dopo una correzione. Google usa `lastmod` solo se lo trova affidabile.

- `_plugins/sitemap_lastmod.rb`: nuovo plugin, prende la data dall'ultimo commit del file. Per CV, progetti e home contano anche i file `_data/index/*.yml` che mostrano; per home, blog e categorie anche l'ingresso di un nuovo post in elenco. Layout, CSS e testi comuni non contano.
- `sitemap.xml`: usa quella data al posto di `site.time`, `post.date` e `page.date`. Se la data non si può ricavare `<lastmod>` viene omesso. `sitemap.lastmod` nel front matter continua ad avere la precedenza.
- `.github/workflows/pages.yml`: `fetch-depth: 0`, perché al plugin serve la storia completa.
- `_plugins/blog_pagination.rb`: le pagine 2..N del blog, che sono `noindex`, escono dalla sitemap. URL totali: 76 → 74.

## [2.3.32] - 2026-12-24 — Post sul Progetto Lanterna

- `_posts/it/2026-12-24-progetto-lanterna-zork-in-italiano.md`: nuovo post, "Progetto Lanterna: le avventure di Zork, finalmente in italiano". Racconta perché il progetto è nato, la ricompilazione dei sorgenti, l'interprete in Rust, il parser italiano, il sito, le illustrazioni da EGA ad Amiga, Zork II e il lavoro con Claude Code. Linka il post sulla traduzione di Morrowind.
- `_layouts/post.html`: nuovo campo facoltativo `related:` nel front matter, un elenco di URL di post da mostrare per primi fra i correlati; i posti che restano si riempiono come prima, con i post più recenti che hanno un tag in comune. Serviva perché i tag recenti (`claude-code`, `ia`) occupavano sempre tutti e tre i posti.
- Il post sul Progetto Lanterna ha il tag `traduzione` e `related:` verso il post su Morrowind, che a sua volta prende il tag `traduzione`: così ognuno compare fra i correlati dell'altro.
- `_posts/en/2026-12-24-progetto-lanterna-zork-in-italian.md`: la versione inglese, "Progetto Lanterna: the Zork adventures, finally in Italian", con `translation_key: progetto-lanterna` come quella italiana. Le stesse immagini; i nomi italiani hanno accanto l'originale inglese (Lord Dimwit Flathead, gli incantesimi dello Stregone, i titoli dei giochi), e la chiusura chiede anche a chi ha tradotto un gioco con parser in un'altra lingua come ha fatto.
- `static/assets/img/blog/progetto-lanterna/`: A ovest della casa a 32 colori, ingrandita 4x, prima dell'indice (`cover.png`), il confronto EGA/Amiga sulle cascate di Aragain (`ega-amiga.png`), quattro luoghi di Zork I (`galleria.png`), la stanza egizia (`egypt-room.png`) e uno screenshot di una partita sul sito (`partita.jpg`). Dal repo di Lanterna: la copertina Facebook ridotta a 1440x810 (`copertina-facebook.jpg`), che fa da immagine del post, il titolo di Zork II (`zork2-titolo.png`) e le prime quattro illustrazioni di Zork II a 64 colori (`zork2-galleria.png`).

## [2.3.31] - 2026-12-24 — Progetto Lanterna fra i progetti

- `_data/index/projects.yml`: nuovo progetto in cima all'elenco, il Progetto Lanterna (progettolanterna.com, repo `progetto-lanterna/progetto-lanterna`): le avventure testuali degli anni '80 in italiano, a partire da Zork.
- `static/assets/img/landing/progetto-lanterna.png`: l'immagine della scheda, l'icona quadrata dell'app di Lanterna (512x512).

## [2.3.30] - 2026-12-24 — Competenze: Microsoft 365

- `_data/index/skills.yml`: nuova categoria "Microsoft 365 & Collaborazione", fra Infrastruttura e Sicurezza, con amministrazione, licensing, Exchange Online e Teams / Teams Rooms. In "Sicurezza & Identity" la voce "AD / Entra ID" diventa "Entra ID", perché Active Directory c'è già in Infrastruttura. Lo stesso file alimenta il CV in PDF (`tools/cv/`).

## [2.3.29] - 2026-11-28 — Title del post sul Colony Plotter

Proposta P3 del SEO Monitor. Nella SERP il title veniva troncato a "ACFS Colony Plotter: dove piantare la prossima bandierina in", quindi "Elite Dangerous" restava fuori e "colonizzare" non c'era.

- `_posts/it/2026-11-21-acfs-colony-plotter-colonizzare-elite-dangerous.md`: il title diventa "ACFS Colony Plotter: quali sistemi colonizzare in Elite Dangerous". La "bandierina" passa nell'intro: "La parte difficile è scegliere dove piantare la prossima bandierina". Il permalink non cambia.

## [2.3.28] - 2026-11-28 — Versione inglese del post sui processi zombie

Proposta P3 del SEO Monitor. Dal 28/08 al 25/11 la query inglese "zombie process" ha avuto 55 impressioni sul post IT, in posizione 7,9, e nessun clic.

- `_posts/en/2015-10-25-find-kill-zombie-processes-linux.md`: nuovo post, traduzione di quello italiano, con title "Find and kill zombie processes on Linux with a bash script". Il permalink è `/en/blog/infrastructure/find-kill-zombie-processes-linux/`. Usa la stessa immagine e lo stesso file da scaricare.
- `_posts/it/2015-10-25-idenficare-processi-zombie-linux.md`: aggiunto `translation_key: linux-zombie-processes`, lo stesso del post EN. In "Funzionamento" c'è una riga nuova: uno zombie non si può terminare, quindi lo script manda `kill -9` al processo padre (la quarta colonna di `ps l`). Va usato sapendo quale servizio si ferma. La stessa riga c'è nel post EN.

## [2.3.27] - 2026-11-21 — Post sull'ACFS Colony Plotter

- `_posts/it/2026-11-21-acfs-colony-plotter-colonizzare-elite-dangerous.md`: nuovo post, il terzo sul lavoro per l'ACFS dopo i due sull'ACFS Server. Racconta il Colony Plotter: perché è nato, il motore che cerca su Spansh attorno alle stazioni di Flotta Stellare, il riordino della 1.9.0, il Ponte e la roadmap. Linka il post sull'ACFS BGS Tool e la seconda parte sull'ACFS Server.
- `static/assets/img/blog/acfs-colony-plotter/`: la copertina (`cover.png`) e quattro screenshot del Colony Plotter: la scheda di un sistema con anelli Pristine, i segni In evidenza nel tema chiaro, il Ponte verso Hyades Sector LY-X a2-0 e la vista da telefono, affiancata al testo.

## [2.3.26] - 2026-11-21 — Description del post sulla traduzione di Morrowind

Proposta P1 del SEO Monitor. Dal 21/08 al 18/11 il post ha avuto 385 impressioni e 4 clic. "morrowind traduzione ita" e "morrowind italiano" contano circa 115 impressioni in posizione 8–10, con 0 clic. La description parlava della storia della traduzione, non del download.

- `_posts/it/2018-04-05-la-traduzione-di-morrowind-e-bloodmoon.md`: nel title "in italiano" diventa "italiana", quindi ora è "La traduzione italiana di Morrowind, Tribunal e Bloodmoon". La description mette in testa il download di Morrowind, Tribunal e Bloodmoon e poi la storia del progetto. Dopo la frase d'apertura c'è una riga che rimanda alla sezione "La traduzione in Italiano di Morrowind - Download". Alle keywords si aggiungono "ita" e "download". Il permalink non cambia.

## [2.3.25] - 2026-11-14 — Description del post EN sul feature update di Windows 10 con KACE

Proposta P3 del SEO Monitor. Il post ha 288 impressioni, 0 clic e posizione media 6,57. La description diceva solo "Using Kace to upgrade a PC…" e non spiegava cosa si impara.

- `_posts/en/2019-12-13-windows10-feature-update-k1000.md`: la nuova description dice cosa insegna il post (distribuire un feature update di Windows 10 con KACE SMA/K1000, passo per passo) e che i passaggi si ripetono per ogni build nuova. Contenuto e URL non cambiano.

## [2.3.24] - 2026-11-14 — Link dalla prima alla seconda parte dell'ACFS Server

Proposta P3 del SEO Monitor. La seconda parte dell'ACFS Server linkava la prima, ma la prima non linkava la seconda.

- `_posts/it/2026-10-23-acfs-server-un-server-nostro-per-il-bgs-di-elite-dangerous.md`: nella sezione "E adesso", "Il prossimo articolo racconta…" diventa "La [seconda parte] racconta…", con il link a `/it/blog/progetti-personali/acfs-server-accesso-con-discord-e-bgs-tally/`. È lo stesso formato del link che la seconda parte ha verso la prima.

## [2.3.23] - 2026-11-14 — robots.txt fuori dalla sitemap

Proposta P3 del SEO Monitor. `robots.txt` ha un front matter perché usa `{{site.url}}`, quindi Jekyll lo tratta come pagina e la sitemap lo elencava tra le pagine da indicizzare.

- `robots.txt`: aggiunto `sitemap: false` al front matter. Il loop di `sitemap.xml` su `site.pages` esclude già le pagine con questo campo. Nella sitemap online era l'unico URL che non fosse una pagina.

## [2.3.22] - 2026-11-14 — Demo dei temi dichiarate a Google

Proposta P2 del SEO Monitor. Le demo di DocSteer e di my-personal-resume-and-blog stanno su cristiancastellari.it ma nessun file del sito le dichiarava ai motori di ricerca.

- `robots.txt`: aggiunta la riga `Sitemap:` per `/docsteer/sitemap.xml`, la sitemap della demo DocSteer, che contiene solo pagine.
- `sitemap.xml`: nel blocco scritto a mano, dopo le due versioni di ipui2ipei, aggiunte `/my-personal-resume-and-blog/en/` e `/my-personal-resume-and-blog/it/`. La sitemap di quel tema contiene anche file che non sono pagine, quindi non va dichiarata così com'è.

## [2.3.21] - 2026-11-14 — Title e description del post EN su WireGuard

Proposta P1 del SEO Monitor. Il post EN su WireGuard ha 1.368 impressioni e 12 clic (CTR 0,88%, posizione media 7,68). Le query "wireguard windows server" e "wg server for windows" sono tra la 9ª e l'11ª posizione, ma title e description non cominciavano con quello che la gente cerca.

- `_posts/en/2026-08-14-fast-solid-vpn-with-wireguard.md`: il title diventa "WireGuard server on Windows Server 2022, clients on Windows 11" (62 caratteri prima del suffisso) e la description comincia con "Set up a WireGuard server on Windows Server 2022". URL e contenuto non cambiano: il permalink usa il nome del file, non il title.

## [2.3.20] - 2026-10-27 — Robo-XCopy, nuovo post in evidenza

- `_data/index/projects.yml`: aggiunta la card di Robo-XCopy nella lista dei progetti, subito prima di DocSteer. Il titolo porta a roboxcopy.com, il pulsante GitHub al repository `Skyflash/RoboXCopy`; l'immagine è la `cover.png` del post.
- `_data/index/projects.yml`: aggiunta la card di ACFS Server, dopo ACFS BGS Tool (già presente). Il repository `ed-acfs/acfs-server` è privato, quindi la card non ha `repo:` né `url:`: niente titolo cliccabile e niente pulsante GitHub che finirebbe in 404. Immagine: `static/assets/img/blog/acfs-server/cover.png`.

- Nuovo post, IT e EN (Progetti Personali / Personal Projects), 27 ottobre: "Robo-XCopy: un front end per robocopy in stile Amiga, scritto in Rust in due ore e mezza". Cos'è e come si usa (DRY RUN, comando sempre visibile, COPY BUILDER), i due temi, le scelte tecniche e quello che ha insegnato robocopy lanciato davvero nei test, compreso il bug della 0.1.0 che richiedeva il Visual C++ Redistributable. Immagini: `static/assets/img/blog/roboxcopy/` (`cover.png`, `builder.png`, `classic.png`, dagli screenshot del repository RoboXCopy). I due post condividono `translation_key: robo-xcopy`. Il post IT ha il campo `social:`.
- `featured: true` passa dai due post su DocSteer-EE a quelli su Robo-XCopy. Nel post EN i link al nuovo sito e all'ACFS BGS Tool sono sostituiti da DocSteer-EE, perché quei due non hanno versione inglese.

## [2.3.19] - 2026-10-24 — Tag dei post cliccabili

I tag in fondo ai post erano etichette mute: servivano solo a scegliere i post correlati. Ora portano a tutti i post con lo stesso tag, senza creare pagine nuove. Una pagina per tag sarebbe stata "thin content" (in italiano 51 tag su 88 sono usati in un solo post) e avrebbe fatto concorrenza alle pagine categoria.

- `_layouts/post.html`: ogni tag è un link `rel="tag"` a `/<lingua>/blog/?tag=<tag>`. L'URL con il parametro ha lo stesso canonical di `/<lingua>/blog/`, quindi per Google non nasce una pagina in più.
- `assets/js/search.js`: con `?tag=` nell'URL il pannello di ricerca si apre con il tag già scritto e mostra tutti i post della lingua che hanno esattamente quel tag, dal più recente, senza il limite di 8 risultati. Non è un match sul testo, che con "ia" troverebbe mezzo blog. Se si modifica il testo si torna alla ricerca normale.

## [2.3.18] - 2026-10-24 — Pagine del blog generate in automatico

Con i due post sull'ACFS Server i post italiani in griglia sono diventati 31 (32 meno quello in vetrina), cioè 3 pagine da 15. Il layout `blog-index` calcolava già 3 pagine e linkava `/it/blog/pagina3/`, ma le pagine della paginazione erano file scritti a mano e la terza mancava: il link "Più vecchi" dalla pagina 2 finiva in 404.

- `_plugins/blog_pagination.rb` (nuovo): un generatore che, per ogni pagina indice con layout `blog-index`, conta i post della sua lingua (meno quello in vetrina, come fa il layout) e crea le pagine `paginaN/` che servono, copiando front matter e contenuto dell'indice con `page_num` e `permalink` propri. Se l'indice ha un `redirect_from` (quello italiano ha `/blog/`), la pagina N prende `/blog/paginaN/`. Gira prima di jekyll-redirect-from, che così vede quei redirect. Funziona perché il sito si pubblica con GitHub Actions: la vecchia pipeline "Deploy from a branch" ignorava i plugin custom.
- `it/blog/pagina2.html` rimosso: ora la genera il plugin. HTML di `/it/blog/pagina2/` e del redirect `/blog/pagina2/` identico a prima.

## [2.3.17] - 2026-10-24 — EDDN come flusso, con un'immagine di lato

- Post "ACFS Server: un server nostro…": la sezione "Da dove arrivano i dati" racconta EDDN come un fiume che non conserva niente e che i tool ascoltano prendendo i dati come arrivano. Accompagnata da un'illustrazione in stile Tron generata con l'AI (`static/assets/img/blog/acfs-server/tron-flusso.jpg`, 720×1013, 200 KB, ritagliata in alto per togliere il bollino "Made with AI").
- `_sass/_blog.scss`: nuova classe `.post-image--side` per le immagini verticali affiancate al testo (flottano a destra al 40%, max 360px, da `$bp-md` in su; sotto tornano centrate). Gli `h2` di `.prose` hanno `clear: both`, così un'immagine flottante non sconfina nella sezione successiva.

## [2.3.16] - 2026-10-24 — Due post sull'ACFS Server

- Nuovo post (IT, Progetti Personali), 23 ottobre: "ACFS Server: un server nostro, a zero euro, per il BGS di Elite Dangerous". Perché l'ACFS BGS Tool è passato da un sito statico a un server sempre acceso: ascoltatore EDDN, SQLite, Docker e Caddy su Oracle Cloud Free, aggiornamento automatico, backup, eventi su Discord e `/v1/site` per la mappa 3D dello squadrone. Copertina: la mappa 3D di flottastellare.it alimentata dal server (`static/assets/img/blog/acfs-server/cover.png`).
- Nuovo post (IT, Progetti Personali), 24 ottobre: "ACFS Server, seconda parte: accesso con Discord, BGS-Tally e una roadmap senza confini". Accesso con Discord senza bot e ruoli come permessi, chiavi BGS-Tally self-service con filtro sul PC del pilota, due bug trovati leggendo il codice del plugin, gli Ordini condivisi e la roadmap. Copertina: il tool alla 1.5.7-beta con "Accedi con Discord" (`static/assets/img/blog/acfs-server-discord-bgs-tally/cover.png`).
- Entrambi con campo `social:` per LinkedIn, Facebook e Threads. Nel primo, il testo colloquiale riscritto con l'autore, che presenta tutte e due le puntate; la riga "la prima è qui 👇" chiude il testo perché `share.py` aggiunge il link in fondo.

## [2.3.15] - 2026-10-11 — Correzioni SEO dal report dell'11/10

- `sitemap.xml`: l'URL scritto a mano `/ipui2ipei/` (dal redesign di agosto solo un redirect `noindex`) sostituito con le due pagine vere del tool, `/ipui2ipei/it/` e `/ipui2ipei/en/`. Il `robots.txt` del repo ipui2ipei vive in `/ipui2ipei/robots.txt` e Google non lo legge, quindi la sua sitemap non veniva mai scoperta.
- `_config.yml`: `title` da "Cristian Castellari — CV, Progetti e Blog" a "Cristian Castellari". jekyll-seo-tag lo aggiunge in coda a ogni title: il suffisso passa da 44 a 22 caratteri e il nome si vede anche con title lunghi. Le due home prendono "CV, Progetti e Blog" / "CV, Projects and Blog" come title proprio. Corretto anche il title della home EN, che finiva con il suffisso italiano.
- `_includes/head.html`: `hreflang="x-default"` verso la versione italiana su ogni pagina con traduzione.

### Repository

- Skill di Claude Code versionate in `.claude/skills/` (installate con `npx autoskills -a claude-code`), così sono disponibili su tutti i PC.

## [2.3.14] - 2026-10-11 — ACFS BGS Tool fra i progetti

- `_data/index/projects.yml`: nuova card "ACFS BGS Tool", subito dopo FlottaStellare.it. Il titolo porta al tool (`flottastellare.it/acfs-bgs-tool/`), il pulsante GitHub al repository `ed-acfs/acfs-bgs-tool`. Immagine: la copertina del post (`static/assets/img/blog/acfs-bgs-tool/cover.png`), riusata senza duplicarla.

## [2.3.13] - 2026-10-08 — Post sull'ACFS BGS Tool

- Nuovo post (IT, Progetti Personali): "ACFS BGS Tool: quattro giorni con Claude Code per il BGS di Elite Dangerous". Racconta per lettori IT il metodo di lavoro con Claude Code, le decisioni di dominio e i limiti delle fonti dati; rimanda al post per i piloti sul sito dello squadrone (`flottastellare.it/blog/acfs-bgs-tool/`). Con campo `social:` per LinkedIn, Facebook e Threads.
- Copertina in `static/assets/img/blog/acfs-bgs-tool/cover.png`, la stessa schermata del tool usata sul sito dello squadrone. Una sola immagine per entrambi i temi: il tool non ha una variante chiara e scura.

## [2.3.12] - 2026-10-03 — LinkedIn con il link di condivisione ufficiale

- `tools/social/share.py`: LinkedIn usa `sharing/share-offsite/?url=` al posto di `feed/?shareActive=true&text=`. Quest'ultimo, non documentato, precompilava il testo ma perdeva il link al post. Ora LinkedIn si comporta come Facebook: link con anteprima nella finestra, testo da incollare dagli appunti. `tools/social/README.md` aggiornato.
- Post di DocSteer-EE (IT): aggiunto il campo `social:` con i testi usati per la condivisione, uno per LinkedIn e Facebook e una versione corta per Threads.

## [2.3.11] - 2026-10-03 — I titoli dei progetti portano alla demo

- `_data/index/projects.yml`: aggiunto `url:` a "My Personal Resume & Blog" (`cristiancastellari.it/my-personal-resume-and-blog/`) e a DocSteer (`cristiancastellari.it/docsteer/`). Il titolo della card porta alla demo, il pulsante GitHub resta sul repository. Nessuna modifica a `_includes/project-card.html`, che gestiva già `url:` prima di `repo:`.

## [2.3.10] - 2026-10-03 — Condivisione dei post sui social

Condivisione semiautomatica su LinkedIn, Facebook e Threads, senza API: le API di LinkedIn per i profili personali richiedono un token da rinnovare a mano ogni 60 giorni, un costo fisso sproporzionato per un post al mese.

- `tools/social/share.py` (nuovo): prende il post più recente (o quello indicato), costruisce l'URL dal `permalink`, controlla che il post sia già online e poi, social per social, copia il testo negli appunti e apre la finestra di condivisione. LinkedIn e Threads la ricevono già compilata con testo e link, Facebook solo con il link (non permette di precompilare il testo). Avvisa se il testo per Threads supera i 500 caratteri. I post con data futura sono ignorati finché non è il loro giorno.
- Testo dal nuovo campo facoltativo `social:` del front matter, una stringa o un testo per social con `default`; senza, usa `intro`.
- `tools/social/README.md` (nuovo): uso e limiti.

## [2.3.9] - 2026-09-26 — CV in PDF rigenerato dai dati del sito

Il PDF scaricabile era fermo al 2021 (generato con wkhtmltopdf, esperienza in Integra senza descrizione, competenze diverse dal sito, indirizzo vecchio). Ora si genera da script, con gli stessi dati della pagina CV, in 2 pagine A4.

- `tools/cv/build.py` (nuovo): legge `_data/index/careers.yml` e `skills.yml` più `tools/cv/cv.yml`, produce l'HTML e lo stampa in PDF con Edge headless. Due versioni dallo stesso template, entrambe in `static/assets/cv/`: pubblica (solo città) e recruiter `CV_Cristian_Castellari_completo.pdf` (indirizzo, telefono, data di nascita, consenso privacy GDPR), quest'ultima ignorata da git. Edge viene lanciato con un profilo dedicato e lo script attende che il PDF sia scritto, perché `msedge.exe` può restituire il controllo prima di aver finito.
- Contenuti del PDF: titolo allineato alla headline di LinkedIn, profilo nella struttura del vecchio CV (competenze comunicative e organizzative, chiusura sul troubleshooting), esperienze (ruoli più vecchi accorciati solo nel PDF), competenze come etichette per area invece delle barre con percentuale, "Progetti principali" di lavoro (Hyper-V 2026, BitLocker 2023, Asset & Systems Management L'Operosa 2022-23, Asset Management Novomatic 2015, consolidamento SO.GE.M.A. 2009-11), "Progetti personali e open source" (DocSteer, il tema del sito, Kace SMA Tools, FlottaStellare.it, nome cliccabile), corsi dal 2020 più una riga per i precedenti. Certificazioni Acronis, Fortinet e ITIL in corso di validità nella colonna laterale. Fonte per certificazioni, corsi e progetti: LinkedIn, settembre 2026. E-mail, sito, LinkedIn e link dei progetti sono cliccabili. In fondo alla colonna blu della seconda pagina: il consenso privacy nella versione recruiter, "Recapiti completi disponibili su richiesta via e-mail" in quella pubblica.
- `tools/cv/cv.css` (nuovo): stile ripreso dal vecchio CV (colonna blu, timeline, Source Sans Pro). Pagina senza margini di stampa con `box-decoration-break: clone` sul contenuto, così la fascia blu arriva al bordo e il padding si ripete su ogni pagina. Font in `tools/cv/fonts/` con licenza OFL.
- `tools/cv/cv.yml` e `tools/cv/README.md` (nuovi): dati del CV non presenti in `_data/` e istruzioni per rigenerare.
- `.gitignore`: esclusi `tools/cv/private.yml` (dati personali, il repo è pubblico), `tools/cv/out/` e il PDF recruiter in `static/assets/cv/`.
- `_config.yml`: `tools` aggiunto a `exclude`, così Jekyll non lo pubblica.
- `static/assets/cv/CV_Cristian_Castellari.pdf`: rigenerato (versione pubblica).

## [2.3.8] - 2026-09-26 — Competenze: nuova area AI

- `_data/index/skills.yml`: aggiunta la categoria "AI & Sviluppo assistito" / "AI & Assisted Development" (fra "Systems Management & Automazione" e "Leadership & Metodologia") con Claude / Claude Code, Prompt & Context Engineering, sviluppo e automazione con AI, MCP / Skill / Agenti. Nessuna modifica a template o stili: la sezione competenze itera già sulle categorie.

## [2.3.7] - 2026-09-01 — Lightbox per le immagini dei post

Un articolo con quattro screenshot ravvicinati aveva bisogno di un modo per ingrandirli. Aggiunto un componente lightbox minimale e senza dipendenze, coerente con la regola "zero JavaScript di terze parti" del sito.

- `assets/js/lightbox.js` (nuovo, ~60 righe, IIFE come gli altri script): delega il click su `.post-image`, crea l'overlay al primo utilizzo, chiude con Esc / click sullo sfondo / pulsante. Blocca lo scroll del `body` mentre è aperto e ripristina il focus alla chiusura. Le immagini diventano `role="button"` + `tabindex="0"` e si aprono anche da tastiera (Invio/Spazio). Se la pagina non ha `.post-image`, lo script esce subito.
- `_sass/_lightbox.scss` (nuovo, importato in `assets/css/main.scss` dopo `blog`): overlay `position: fixed` a `z-index: 200` (sopra la navbar sticky a 50 e lo skip link a 100), sfondo `rgba(0,0,0,0.92)`, transizione di opacità gestita dalla regola globale `prefers-reduced-motion`. `cursor: zoom-in` sulle `.post-image`, `zoom-out` sull'immagine ingrandita.
- `_includes/footer.html`: aggiunto il tag `<script>` per `lightbox.js` nella lista in fondo al body.
- Progressive enhancement puro: senza JS le immagini restano inline e leggibili, solo non ingrandibili. Vale per tutte le `.post-image` del sito, comprese le copertine degli articoli.

## [2.3.6] - 2026-08-30 — Migrazione commenti da Disqus a Giscus

Disqus richiede la registrazione a un servizio che pochi lettori usano davvero, ed è un ulteriore fornitore di terze parti da gestire nel cookie banner. Passato a [Giscus](https://giscus.app) (open source, MIT): i commenti diventano thread di GitHub Discussions nel repository del sito, senza infrastruttura da mantenere e senza cookie di tracciamento propri — resta comunque richiesto un account GitHub per commentare.

- `_config.yml`: rimosso il blocco `disqus:`, aggiunto `giscus:` con `repo`/`repo_id`/`category`/`category_id` (valori generati su giscus.app per questo repository, categoria Discussions "Announcements" così solo i maintainer/giscus possono aprire nuove discussion — i lettori possono comunque rispondere).
- `_includes/comments.html`: riscritto da zero. Il vecchio embed Disqus sfruttava il blocco dichiarativo di CookieConsent (`type="text/plain" data-category="thirdparty"`), ma quel meccanismo usa proprio l'attributo `data-category` — che per Giscus indica invece la categoria della Discussion GitHub, quindi sullo stesso tag sarebbe entrato in conflitto con se stesso. Risolto caricando lo script `giscus.app/client.js` in modo imperativo via `window.loadComments()`, con lo stesso pattern già usato per `loadAnalytics()`.
- `_includes/cookieconsent.html`: `onConsent`/`onChange` ora richiamano anche `loadComments()` se la categoria "terze parti" è stata accettata; testi IT/EN del banner e del pannello preferenze aggiornati per citare Giscus invece di Disqus.
- `assets/js/theme.js`: il vecchio hack `DISQUS.reset` (necessario perché Disqus legge il colore di sfondo una sola volta al caricamento) sostituito dal meccanismo nativo di Giscus — un `postMessage({ giscus: { setConfig: { theme } } })` all'iframe `iframe.giscus-frame`, che aggiorna il tema live senza ricaricare l'embed.
- `_data/i18n.yml`: testo `comments_js_required` (fallback noscript) aggiornato per Giscus.
- `it/about/privacy.md`: riscritta la sezione dedicata (dati raccolti, luogo di trattamento, modalità di opt-out/cancellazione commenti) per riflettere il funzionamento reale di Giscus, non solo un cerca-e-sostituisci del nome — i dati trattati sono diversi (username/avatar pubblico GitHub anziché nome/mail liberi inseriti in un form).
- `README.md`: aggiornati i riferimenti a Disqus nella descrizione delle feature e nella sezione di configurazione.

## [2.3.5] - 2026-08-29 — SEO: noindex sulla paginazione, rimosso microdata inutilizzato

Da un'analisi SEO del sito: title e meta description erano identici tra `/it/blog/` e `/it/blog/pagina2/` (entrambi ereditano `title: Blog` dal front matter), un classico "duplicate meta tag" segnalabile in Search Console.

- `_includes/head.html`: `<meta name="robots">` ora condizionale su `page.page_num` — `noindex,follow` dalla pagina 2 in poi della paginazione del blog, `index,follow` altrove. Le pagine successive alla prima non hanno contenuto unico da posizionare, quindi non serve indicizzarle: i link ai post restano seguiti (`follow`) per il crawling.
- `_layouts/default.html`: rimosso `itemscope itemtype="http://schema.org/Person"` dal tag `<html>` — non c'era nessun `itemprop` associato in tutta la codebase, quindi non produceva dati strutturati validi. I dati strutturati reali del sito arrivano già dal JSON-LD generato da `jekyll-seo-tag`.

## [2.3.4] - 2026-08-25 — Tema chiaro: sfondo meno "sparante" (da verificare su mobile)

Su segnalazione che il bianco puro del tema chiaro "spara" troppo.

- `_sass/_tokens.scss`: `--color-bg` da `#ffffff` a `#f1f2f4`, `--color-bg-subtle` da `#f6f7f9` a `#e6e8eb`. Di conseguenza scurito anche `--color-border` da `#e3e6ea` a `#d7dade`, altrimenti troppo vicino al nuovo `--color-bg-subtle` e i bordi delle card sarebbero diventati quasi invisibili nelle sezioni "subtle". Solo tema chiaro, tema scuro invariato.
- Commit isolato apposta: se il grigio non convince su mobile, `git revert` di questo commit riporta al bianco puro senza toccare gli altri fix di accessibilità del commit precedente.

## [2.3.3] - 2026-08-25 — Accessibilità: skip link, reduced motion, contrasto link

Audit rapido su WCAG 2.2 (skill `accessibility`): tre lacune trovate e sistemate.

- `_layouts/default.html`, `_sass/_layout.scss`, `_data/i18n.yml`: aggiunto uno skip link ("Vai al contenuto" / "Skip to content") subito dopo `<body>`, visibile solo al focus da tastiera (`.skip-link:focus-visible`) — prima chi naviga da tastiera o screen reader doveva attraversare tutto l'header (brand, switch tema, switch lingua, ricerca, menu, submenu blog) prima di arrivare al contenuto, su ogni pagina.
- `_sass/_reset.scss`: aggiunta `@media (prefers-reduced-motion: reduce)` che disattiva `scroll-behavior: smooth` e azzera la durata di transizioni/animazioni per chi ha impostato "riduci le animazioni" nel sistema.
- `_sass/_tokens.scss`: `--color-accent` scurito da `#3385ff` (~3.5:1 di contrasto su bianco, sotto la soglia AA 4.5:1 per il testo dei link) a `#1e6fe0` (~4.8:1, era già il colore hover); nuovo `--color-accent-hover` `#1656b8`. Solo tema chiaro — in tema scuro l'accent (`#5b9dff` su `#12141a`, ~6.8:1) era già a norma. La sottolineatura dei link nel testo prosa (`.prose a`) era già presente, non serviva aggiungerla.

## [2.3.2] - 2026-08-19 — Saluto personale in cima alla pagina Contatti

Portato da ipui2ipei lo stesso saluto personale al posto del titolo H1 generico ("Ciao, sono Cristian!" / "It's-a me, Cristian!", omaggio a Mario), già annotato come "da riportare, prima o poi" sul sito principale.

- `_layouts/page.html`: `<h1>{{ page.heading | default: page.title }}</h1>` — nuovo campo front matter opzionale `heading` per sostituire il testo del titolo visibile senza toccare `page.title`, che resta invariato per `<title>`/meta description e per le altre pagine che usano questo layout (non impostano `heading`, quindi il fallback lascia tutto com'era).
- `_data/i18n.yml`: nuova voce `contact_greeting` (it/en).
- `it/contatti.html`, `en/contact.html`: aggiunto `heading: "Ciao, sono Cristian!"` / `heading: "It's-a me, Cristian!"` in front matter.

## [2.3.1] - 2026-08-18 — Fix testo invisibile di Disqus dopo un cambio tema

Segnalato un bug: il banner "Regolamento dei commenti" di Disqus, leggibile in tema scuro, diventava praticamente invisibile (restavano visibili solo link e bottone) passando al tema chiaro con lo switcher del sito. Non è un'impostazione lato Disqus: Disqus decide se disegnarsi chiaro o scuro leggendo il colore di sfondo che eredita **una sola volta**, al momento in cui l'embed viene caricato — cambiare tema dopo, senza ricaricare la pagina, lo lascia con lo schema colori sbagliato per il nuovo sfondo (testo bianco su sfondo ormai chiaro).

- `assets/js/theme.js`: alla selezione di un nuovo tema, se l'embed Disqus è già stato caricato (`window.DISQUS` esiste, cioè l'utente ha dato consenso "terze parti" su un post con commenti), viene invocato `DISQUS.reset({ reload: true, config: disqus_config })` per forzare una nuova rilevazione del colore di sfondo sul tema appena scelto, riusando la stessa configurazione di pagina (`page.url`/`page.identifier`) già definita in `_includes/comments.html` — nessun nuovo thread, solo un ridisegno.

## [2.3.0] - 2026-08-17 — Migrazione a Jekyll 4 + GitHub Actions

Sostituita, sul branch `explore/github-actions-jekyll4` (poi mergiato in `master`), la gem `github-pages` (che fissa Jekyll a 3.10.0 e libSass 1.x per la pipeline legacy "Deploy from a branch") con Jekyll 4.4.1 e i plugin dichiarati direttamente nel `Gemfile`, passando la pubblicazione a GitHub Actions.

### Migrazione Jekyll 4 e nuovi workflow

- `Gemfile`: `jekyll ~> 4.3` (risolto a 4.4.1) e `jekyll-sass-converter ~> 3.0` (Dart Sass, al posto della libSass 1.5.2 deprecata) dichiarati direttamente, non più tramite `github-pages`; aggiunta `kramdown-parser-gfm` (prima arrivava come dipendenza transitiva).
- Verificata l'assenza di regressioni con un confronto completo, file per file, fra l'output della build legacy (Jekyll 3.10/libSass) e quello della nuova pipeline (Jekyll 4.4.1/Dart Sass): pagine HTML identiche byte per byte, CSS semanticamente identico (solo differenze cosmetiche di minificazione fra i due compilatori Sass), unica differenza reale un file CSS orfano (`style.css`, mai referenziato da alcuna pagina, residuo dei temi bundlati in `github-pages`) che la build legacy includeva per errore anche nella sitemap e che Jekyll 4 non genera più.
- Due nuovi workflow GitHub Actions:
  - `.github/workflows/build-check.yml`: build + `html-proofer` (link interni, immagini, anchor) su ogni push/pull request di ogni branch — solo verifica, nessuna pubblicazione.
  - `.github/workflows/pages.yml`: build + deploy vero e proprio su GitHub Pages (`actions/upload-pages-artifact`, `actions/deploy-pages`), attivo su push a `master`, manualmente, e ogni giorno alle 5:00 UTC — il rebuild schedulato serve a pubblicare da soli i post con data futura una volta arrivato il loro turno (Jekyll esclude i post futuri ad ogni build; senza un rebuild periodico resterebbero invisibili finché non arriva un push manuale).

### Bug scovati (e corretti) dai nuovi controlli

- `_posts/it/2019-12-13-aggiornare-windows10-k1000.md`: un link Microsoft andava a capo dentro l'URL in markdown, producendo uno spazio letterale nell'URL renderizzato — tollerato in silenzio dalla pipeline legacy, ma non da `jekyll-target-blank` (vedi sotto), che è andato in errore alla build. Corretto unendo le righe.
- `_posts/it/` e `_posts/en/2018-02-14-k1000-report-pc-with-smartcard-reader.md`: link interno `#the-kscript` che puntava a un anchor inesistente — l'heading reale ("The KScript (smarcard.vbs)") genera l'id `the-kscript-smarcardvbs`. Trovato da `html-proofer`, corretto in entrambe le lingue.
- `Gemfile`: la gem `wdm` (solo Windows) era condizionata con `if Gem.win_platform?`, un `if` Ruby valutato alla lettura del Gemfile — su CI Linux la gem sparisce dal Gemfile mentre resta nel lockfile, mandando in conflitto la modalità frozen usata in CI ("Some dependencies were deleted from your gemfile"). Corretto con `platforms: [:windows]`, il meccanismo nativo di Bundler per questo caso.
- `Gemfile.lock`: generato solo su Windows (piattaforma `x64-mingw-ucrt`), mancava la piattaforma `x86_64-linux` necessaria ai runner Ubuntu di GitHub Actions — `bundle install` falliva subito in CI. Aggiunta con `bundle lock --add-platform x86_64-linux`.

### Nuovi plugin e piccoli miglioramenti

- `jekyll-target-blank`: link esterni con `target="_blank" rel="noopener noreferrer"` automatico, in tutto il sito.
- Campo front matter manuale `last_modified_at` sui post, mostrato in `_layouts/post.html` come "Aggiornato il" quando diverso dalla data di pubblicazione — **volutamente manuale**, non calcolato automaticamente dal log Git (`jekyll-last-modified-at`, scartato): la migrazione multilingua IT/EN di agosto ha riscritto quasi tutti i post storici, un calcolo automatico avrebbe segnato "aggiornato" quasi ogni articolo del blog alla stessa data, anche dove nulla è cambiato nel merito.
- `fetchpriority="high"` sulle immagini sopra la piega (avatar in home, post in evidenza nell'indice blog, copertina dell'articolo) — le uniche tre posizioni del tema dove compare un'immagine "hero"; non toccato `project-card.html`, che è sotto la piega e ha già `loading="lazy"`.
- `html-proofer`, oltre ai due fix sopra, configurato con `--no-enforce-https` (alcuni post storici linkano risorse esterne rimaste solo in `http://`, non link rotti) e `--ignore-urls` sui `mailto:?subject=...&body=...` dei pulsanti "condividi via email" (nessun destinatario di proposito, falso positivo del controllo).
- Nuovo `static/assets/img/favicon.jpg` (sostituisce il vecchio, generato da `favicon.svg`) e nuovo `favicon.png` con sfondo trasparente.

## [2.2.8] - 2026-08-16 — Google Analytics 4 con caricamento subordinato al consenso

Sostituito il vecchio script Universal Analytics (`analytics.js`, dismesso da Google a luglio 2023 e già disattivato qui) con Google Analytics 4 (`gtag.js`), seguendo lo stesso schema già collaudato su ed-acfs.github.io. A differenza della vecchia integrazione, lo script GA ora si carica solo dopo il consenso esplicito dell'utente, non incondizionatamente.

- `_includes/analytics.html` rimosso, sostituito da `_includes/tracking.html`: definisce `loadAnalytics()` (gtag.js con `anonymize_ip: true`) solo se `site.ga.id` è impostato, ma non la esegue.
- `_includes/cookieconsent.html`: nuova categoria `analytics` nel banner, con `onConsent`/`onChange` che invocano `loadAnalytics()` solo se l'utente ha accettato quella categoria. Aggiornate le traduzioni IT/EN del banner e del pannello preferenze.
- `_includes/head.html` include `tracking.html` (definizione della funzione, presto in pagina); `_includes/footer.html` non include più il vecchio `analytics.html`.
- `_config.yml`: rimosso il blocco `go:` (Google Optimize, dismesso da Google nel 2023); impostato `ga.id` con il Measurement ID della nuova proprietà GA4 creata per `cristiancastellari.it`.
- `it/about/privacy.md`: aggiunta la categoria "Analisi (statistica)" tra i cookie descritti e una voce dedicata a Google Analytics nella sezione "Cookie di terze parti" (dati raccolti, anonimizzazione IP, luogo di trattamento, modalità di opt-out).
- Verificato con build locale (`bundle exec jekyll build`) che lo script GA venga generato correttamente con il Measurement ID reale, e che resti comunque subordinato al consenso (nessuna chiamata a `loadAnalytics()` finché l'utente non accetta la categoria "analytics" nel banner).

## [2.2.7] - 2026-08-16 — Massimo 3 post correlati in "Potrebbe interessarti anche"

`_layouts/post.html` mostrava fino a 4 post correlati in una griglia a 3 colonne (`grid--3`): il quarto andava a capo da solo, rompendo la griglia. Ridotto `maxRelated` da 4 a 3 per riempire sempre la riga senza aggiungere una quarta colonna. Verificato in locale con `bundle exec jekyll serve` che, su un post con almeno 3 correlati per tag, la sezione mostri esattamente 3 card allineate.

## [2.2.6] - 2026-08-14 — Recuperate le cover originali di 4 post storici

Ritrovato un backup completo (non solo il dump del database) del vecchio blog WordPress, comprensivo della cartella `wp-content/uploads` con i file media originali — fino ad oggi si pensava che le immagini fossero perse per sempre dopo l'attacco ransomware. Da qui recuperate le immagini "in evidenza" originali (il campo WordPress separato dal contenuto del post, non un semplice `<img>` nel testo — per questo erano sfuggite a un primo controllo basato solo sul contenuto) di 4 post storici che sul sito nuovo risultavano senza cover:

- "Backup automatizzato dei database su SQL Express" (IT+EN): foto stock di un hard disk aperto; recuperato anche lo screenshot originale di Task Scheduler, reinserito nel punto del testo in cui compariva ("Schedulazione").
- "Script bash per il backup di un database MySQL": la maglietta "I just took a HUGE mySQL DUMP".
- "Come proteggere un sito dagli attacchi - Parte 1 - I bad crawler": il robottino "We want all your keywords".
- "Come proteggere un sito dagli attacchi - Parte 2 - Il file .htaccess": l'illustrazione "BAD ROBOT".

## [2.2.5] - 2026-08-14 — Link al feed RSS nell'indice del blog

`feed.xml` esisteva già (feed custom, non dal plugin `jekyll-feed`) ma era raggiungibile solo dalla piccola icona nel footer. Aggiunto un link "Feed RSS" ben visibile, allineato a destra sulla stessa riga del titolo "Blog".

- `_layouts/blog-index.html`: nuovo link icona+testo verso `/feed.xml`, riusando la stringa i18n `footer_aria_feed` già presente per il link del footer.
- `_sass/_layout.scss`: nuovo modificatore `.section-header--blog` (flex, titolo a sinistra e link a destra) e stile `.rss-link` con il classico arancione RSS.
- Verificato in locale che `/feed.xml` sia XML valido, si rigeneri ad ogni build con tutti i post in ordine cronologico corretto e rifletta subito le modifiche al front matter (es. i title della voce precedente).

## [2.2.4] - 2026-08-14 — Audit SEO e social sharing dei post

Verifica sistematica di meta tag, description e immagini di condivisione su tutti i 31 post (IT+EN), confrontando front matter dichiarato e HTML effettivamente generato da `jekyll-seo-tag`.

- `_config.yml`: `twitter:card` da `summary` a `summary_large_image` — con `summary` le anteprima su X/Twitter mostravano un'immagine piccola e quadrata, sprecando le cover panoramiche presenti sulla maggior parte dei post.
- Riscritte le `description` di 15 post (IT+EN) troppo lunghe (fino a 419 caratteri, praticamente il primo paragrafo incollato) o troppo corte (<70 caratteri), portandole nella fascia utile prima del troncamento su Google/social.
- Accorciati 5 title fuori misura (fino a 118 caratteri) rimuovendo i sottotitoli tra parentesi che li allungavano oltre la soglia di troncamento nei risultati Google; i title solo leggermente sopra soglia sono stati lasciati invariati per non alterare inutilmente la voce dei post.
- **Post senza immagine propria non avevano alcun `og:image`/`twitter:image`**: verificato nel sorgente del plugin (`jekyll-seo-tag`, `image_drop.rb`) che non esiste un fallback automatico — chi condivideva quei post sui social vedeva una card senza anteprima. Aggiunta un'immagine placeholder generica (`static/assets/img/blog/blog-cover-generic.png`) come default via `defaults:` in `_config.yml` (scope `_posts`) per ogni post privo di `image`; in attesa di cover dedicate per i post più vecchi.
- `_layouts/post.html`: la cover placeholder è esclusa esplicitamente dal rendering della hero image in pagina (mostrata solo nei meta tag social), per non far comparire un banner di branding generico dentro vecchi articoli tecnici che non ne avevano mai avuto uno.

## [2.2.3] - 2026-08-14 — Post in evidenza nell'indice del blog

Ispirato da [jekyllpad.com/blog](https://www.jekyllpad.com/blog): un post per lingua può essere marcato `featured: true` nel front matter per comparire in una card grande in cima all'indice del blog (solo prima pagina), escluso dalla griglia normale sottostante per non duplicarlo. Nessun post è featured di default: è una scelta editoriale esplicita, non calcolata automaticamente sull'ultimo pubblicato.

- `_layouts/blog-index.html`: individua il post `featured` (per lingua) via `where: "featured", true`, lo esclude dalla lista normale ricostruendo l'array con `push` (stesso idioma già usato per i post correlati in `post.html` — niente `where_exp`, evitato di proposito: causa nota di instabilità con condizioni multiple su Jekyll 3.10, vedi voce 2.0.1 più sotto).
- Nuovo componente `.featured-post` in `_sass/_blog.scss`: immagine a sinistra (42% larghezza) e testo a destra su desktop, impilati su mobile; badge "In evidenza"/"Featured" con sfondo pieno e icona stella (prima versione, con sfondo tenue, giudicata poco visibile).
- **Iterazioni sul ritaglio dell'immagine**: un primo tentativo con `object-fit: cover` e altezza fissata (poi rapporto 16:9) tagliava il testo incorporato nelle grafiche di copertina — prima il titolo "WireGuard" in alto, poi un banner panoramico ("Alto Comando Flotta Stellare", proporzioni 4:1) illeggibile perché tagliato ai lati. Le copertine di questo blog sono spesso grafiche con testo a posizioni imprevedibili, non foto: nessun `object-position` fisso va bene per tutte. Risolto abbandonando il ritaglio, lasciando ogni immagine alle sue proporzioni naturali (`height: auto`) — stesso approccio già usato da `.post-image` sugli articoli.

## [2.2.2] - 2026-08-14 — Breadcrumb su articoli e pagine categoria

### Navigazione e SEO: breadcrumb con dati strutturati

Aggiunto un breadcrumb (Home / Blog / Categoria / Titolo) sugli articoli del blog e sulle pagine categoria (Home / Blog / Categoria), sia come nav visibile sia come JSON-LD `BreadcrumbList` — utile per la navigazione e perché Google lo usa per sostituire l'URL nudo con un percorso leggibile nei risultati di ricerca. `jekyll-seo-tag` (già in uso per SEO/Open Graph) non genera breadcrumb di suo: verificato sull'output compilato, produce solo schema `BlogPosting`/`WebSite`/`Person`. Aggiunto quindi un secondo blocco `application/ld+json` indipendente (pratica comune, pagine con più blocchi JSON-LD sono valide).

- Nuovo `_includes/breadcrumb.html`: genera nav visibile e JSON-LD dagli stessi due array (`labels`/`urls`) passati dal layout chiamante, cosicché i due non possano mai disallinearsi. Costruiti con il filtro `push` (già usato in `post.html` per i post correlati) invece di serializzazioni testuali fragili — Liquid non supporta letterali hash, ma supporta array reali.
- Wired in `_layouts/post.html` e `_layouts/category.html`; nuovo stile `.breadcrumb` in `_sass/_components.scss`.

### Riordino header articolo

Diverse iterazioni sul posizionamento di meta-info (data/parole/tempo di lettura) e categoria nell'header di `_layouts/post.html`, con verifica visiva ad ogni passaggio (screenshot chiaro/scuro/mobile):

- La riga meta-info, prima sopra il titolo, ora sta subito sotto (nuova classe `.post-meta` in `_sass/_blog.scss`, stessa colonna di lettura da 760px di titolo/testo — motivo del primo tentativo fallito: il breadcrumb, inserito fuori da `.post-header`, restava ancorato al bordo dell'intero container da 1360px invece che alla colonna centrata, disallineato dal titolo).
- La pill della categoria, ridondante subito sotto al breadcrumb (che la mostra già), spostata sotto la riga meta invece che sopra.
- Spaziatura fra breadcrumb e titolo ridotta (24px → 8px, sembrava eccessiva).

## [2.2.1] - 2026-08-14 — Layout dedicato per la pagina Progetti

### Griglia dei progetti troppo stretta — layout dedicato in stile Blog

La pagina Progetti (`en/projects.html`, `it/progetti.html`) riusava `layout: page`, pensato per contenuti testuali lunghi (CV, Contatti): il contenuto veniva avvolto in `.prose`, con `max-width: 760px` per la leggibilità del testo. Applicato a una griglia a 3 colonne di card, il vincolo schiacciava ogni card a ~245px di larghezza, rendendo le descrizioni strette su 4-5 righe.

Primo tentativo (poi scartato): un flag `wide` in `layout: page` che allargava il container a 1600px e saltava `.prose` solo per quella pagina — funzionante ma una toppa su un layout condiviso con CV/Contatti/Privacy, e con un effetto collaterale: il titolo "Progetti" risultava disallineato rispetto al titolo delle altre pagine su viewport di larghezza intermedia (1360–1600px), dove il container standard restava centrato con margine mentre quello allargato no.

Sostituito con un layout dedicato, `_layouts/projects.html`, sul modello di `_layouts/blog-index.html` (che non ha mai sofferto il problema, non passando da `.prose`): titolo e griglia nello stesso `.container` standard (1360px), senza alcun vincolo aggiuntivo. Le card ora hanno la stessa larghezza (~420px) di quelle del Blog, il titolo è allineato a tutte le altre pagine del sito, e `_layouts/page.html` è tornato alla sua forma originale, senza condizionali.

### Rifinitura testi delle descrizioni progetti

Titoli e descrizioni in `_data/index/projects.yml` chiariti (es. "Italian Translation Project" per l'ITP) e punteggiatura uniformata.

## [2.2.0] - 2026-08-14 — Cookie consent, SEO social e favicon configurabile

### Cookie consent: da cookie-bar.eu a CookieConsent v3

`cookie-bar.eu` (script caricato in `_includes/cookieconsent.html`) è fermo alla versione 1.10.3, pubblicata il 17 luglio 2023 — oltre tre anni senza aggiornamenti. Sostituito con [CookieConsent v3](https://cookieconsent.orestbida.com/) (orestbida, MIT, ultimo push a fine luglio 2026), scelto rispetto a `tarteaucitron.js` (alternativa altrettanto valida) principalmente per il peso: ~23KB minificati contro ~87KB, coerente con un sito che si dichiara "senza JavaScript di terze parti" nel proprio README.

- Due categorie di consenso: `necessary` (readonly) e `thirdparty` (per Disqus, estendibile a futuri embed). Testi del banner e del pannello preferenze in italiano/inglese nativi nella libreria, con `autoDetect: 'document'` che legge la `<html lang>` già impostata da ogni pagina — zero codice di i18n aggiuntivo.
- **Bug fix — il consenso granulare non faceva mai caricare Disqus**: con la vecchia libreria, `_includes/comments.html` controllava solo il cookie generico "accetta tutto" (`cookiebar=CookieAllowed`), ignorando il cookie granulare per le terze parti. Un visitatore che sceglieva "accetto solo le terze parti" — la categoria esatta a cui appartiene Disqus — non vedeva comunque i commenti. Risolto passando al meccanismo dichiarativo di CookieConsent (`manageScriptTags`): lo script di embed di Disqus è ora un `<script type="text/plain" data-category="thirdparty" data-src="...">`, attivato dalla libreria stessa in base alla categoria realmente accettata.
- Nuovo `_sass/_cookieconsent.scss`: rimappa le variabili CSS della libreria (`--cc-bg`, `--cc-btn-primary-bg`, ecc.) sui token del sito (`--color-*` in `_tokens.scss`), così banner e pannello preferenze ereditano automaticamente chiaro/scuro/automatico senza bisogno della classe `.cc--darkmode` della libreria né di JS aggiuntivo.
- Aggiunto un link "Preferenze cookie" nel footer (`_includes/footer.html`, nuova chiave `footer_cookie_prefs` in `_data/i18n.yml`) che riapre il pannello preferenze in qualsiasi momento — poter revocare/cambiare il consenso con la stessa facilità con cui lo si dà è un requisito delle linee guida del Garante Privacy (giugno 2021), non solo una comodità.

### SEO: i profili social non comparivano mai nel JSON-LD della home

Il blocco `social: {name, links}` in `_config.yml` esisteva da tempo ma non produceva **mai** output: `jekyll-seo-tag` considera "home" solo le pagine con url esattamente `/` o `/about/` (vedi `HOMEPAGE_OR_ABOUT_REGEX` nel gem), mentre le home di questo sito vivono sotto `/it/` ed `/en/` per via del routing bilingue — quella regex non scattava mai, quindi `sameAs`/tipo `WebSite` non venivano mai emessi nel JSON-LD, a prescindere da cosa contenesse `social.links`. Verificato confrontando il JSON-LD generato prima/dopo in `_site/it/index.html`.

- Aggiunto un override esplicito `seo: {type: WebSite, links: [...]}` nel front matter di `it/index.html` ed `en/index.html` (unico modo per bypassare il bug della regex), con l'elenco profili aggiornato — includeva Bluesky, mai aggiunto a `social.links` nonostante fosse già presente in `author.bluesky` e nel footer.
- Rimosso il blocco `social:` da `_config.yml`, ormai ridondante e senza alcun consumer.

### Rebrand X (ex Twitter)

`jekyll-seo-tag` 2.8.0 (versione fissata dalla gem `github-pages` usata per il deploy) non ha alcuna chiave "x": genera ancora `twitter:card`/`twitter:site`/`twitter:creator` (nomi invariati anche dopo il rebrand, X li supporta così). Aggiornato quello che è codice nostro, non del plugin:

- Link footer e pagine Contatti (IT/EN) da `twitter.com` a `x.com`.
- Nuova icona SVG dedicata (`_includes/icons/x.html`) al posto di `fa-twitter` — Fork Awesome è un fork di Font Awesome 4 (2015), mai aggiornato dopo il rebrand X del 2023: il logo non esiste nel set.

### Favicon configurabile e ridisegnata

Portata da [my-personal-resume-and-blog](https://github.com/Skyflash/my-personal-resume-and-blog) la stessa idea: nuova chiave `favicon:` in `_config.yml`, usata da `_includes/head.html` e `404.html` al posto del path hardcoded — un fork cambia la favicon in un punto solo.

- Nuovo `static/assets/img/favicon.svg`: monogramma "C" (le iniziali di nome e cognome coincidono) disegnato come singolo arco, con un trattino a fianco che richiama il cursore di un prompt di terminale — nod al contenuto del blog (VPN, KACE, backup, script). Colore `#3385ff`/`#5b9dff` (accent chiaro/scuro del sito) con variante automatica via `prefers-color-scheme` incorporata nell'SVG stesso.
- Sostituisce il vecchio `favicon.jpg`, in uso da circa vent'anni; il file resta nel repo ma non è più referenziato da nulla.

## [2.1.2] - 2026-08-14 — Sitemap pulita e icone nelle card dei post

### Sitemap — pagine tecniche e redirect duplicati esclusi

`sitemap.xml` includeva per errore pagine non-contenuto (`assets/css/main.css`, `search.json`, `feed.xml`, `404.html`, nessuna delle quali aveva mai impostato `sitemap.exclude` nel front matter) e, soprattutto, tutte le pagine di redirect generate da `jekyll-redirect-from`: il plugin le marca già con `sitemap: false`, ma il template controllava solo il formato annidato `sitemap.exclude == "yes"`, ignorando il flag booleano — corretto aggiungendo `or page.sitemap == false` alla condizione. URL totali nel sitemap generato: 104 → 55. Disattivata anche la generazione di `redirects.json` (`redirect_from: {json: false}` in `_config.yml`): non è referenziato da nessuna pagina/script del sito ed era comunque in conflitto con il `Disallow: /*.json` di `robots.txt`.

### Icona per-post nelle card del blog

Il front matter di quasi ogni post porta da sempre un campo `icon:` (classe Fork Awesome, es. `fa-lock`), eredità del vecchio sito WordPress — sopravvissuto alla ricostruzione 2.0.0 ma mai consumato da nessun layout/include. Aggiunto il rendering in `_includes/post-card.html`: l'icona compare in basso a destra della card (`.card__footer`), allineata alla pill della categoria, colorata con `--color-accent`. Prima versione provata accanto al titolo — scartata dopo verifica visiva (stesso colore del testo del titolo, poco leggibile/efficace); provata anche con colore muted prima di stabilizzarsi sull'accento.

## [2.1.1] - 2026-08-13 — Fix paginazione blog e limite home

### Bug fix — post in un'altra lingua nel blog

`_layouts/blog-index.html` per la lingua IT usava `paginator.posts` di `jekyll-paginate`, che pagina **tutti** i `site.posts` senza modo di filtrare per lingua — appena sono comparsi i primi post inglesi, sono spuntati anche nell'elenco del blog italiano. Il plugin è stato rimosso del tutto (era usato solo lì) e sostituito con paginazione manuale filtrata per `page.lang`, implementata con i parametri `offset:`/`limit:` del tag `{% for %}` (non un filtro — vedi sotto). `_config.yml`: tolto `jekyll-paginate` dai plugin e `paginate`/`paginate_path`, aggiunta la chiave `blog_posts_per_page`.

### Bug fix — "Ultimi articoli" in home mostrava tutti i post

`{{ site.posts | where: ... | limit: 6 }}` non troncava nulla: **`limit` non esiste come filtro Liquid** (esiste solo come parametro del tag `{% for %}`, es. `{% for x in y limit:3 %}`), quindi in modalità non-strict di Jekyll veniva ignorato silenziosamente e la sezione mostrava tutti e 23 i post italiani invece di un numero limitato — bug presente fin dall'introduzione della sezione, mascherato dal fatto che con pochi post il risultato "sembrava" quasi giusto. Sostituito con il filtro `slice: 0, 6`, che tronca davvero l'array. Portato anche il numero di articoli mostrati in home da 3 a 6.

## [2.1.0] - 2026-08-13 — Sito multilingua (IT/EN)

### Contesto

Il sito era mono-lingua (italiano). Aggiunto l'inglese per chrome, pagine principali (Home, CV, Progetti, Contatti) e blog **da qui in avanti**: i 23 post storici (e quelli già schedulati) restano solo in italiano, senza traduzione retroattiva. GitHub Pages builda in modalità "safe" con una whitelist di plugin che non include soluzioni i18n standard per Jekyll (`jekyll-polyglot`, `jekyll-multiple-languages-plugin`), quindi tutto è stato gestito con Liquid/front matter puri, riusando i meccanismi già presenti nel sito. (Il tedesco era stato implementato in un primo momento e poi rimosso prima del rilascio: manteneva a parità la complessità architetturale ma raddoppiava il lavoro di traduzione, senza un pubblico target chiaro per ora.)

### Permalink e redirect

- Entrambe le lingue vivono sotto prefisso: `/it/`, `/en/`. Gli URL italiani precedenti (senza prefisso) diventano redirect verso l'equivalente `/it/...`, via `jekyll-redirect-from` (già usato per i redirect dal vecchio WordPress) — nessun URL storico rotto.
- Slug della sezione `/en/` tradotti in inglese dove ha senso (`/en/projects/`, `/en/contact/`, `/en/infrastructure/`, `/en/work-philosophy/`, `/en/personal-projects/`, `/en/outside-office/` — non `/en/progetti/`), lasciati invariati solo per parole già neutre o nomi propri (`tools`, `kace`).
- `404.html` resta l'unica pagina non prefissata (vincolo GitHub Pages: dev'essere in root) ed è stata resa bilingue inline.

### Architettura

- Nuovo `_data/i18n.yml`: dizionario di stringhe UI condivise (nav, bottoni social, paginazione, badge "Attuale", 404, ecc.), consumato via `site.data.i18n.<chiave>[short_lang]`.
- `_data/index/careers.yml`, `projects.yml`, `skills.yml`: campi testo passati da scalare a mappa `{it, en}` — sostituito lo scaffold `{detail, i18n}` mai attivato che era già presente (nessun `language.yml` di supporto, zero riferimenti a `.i18n` in `_layouts`/`_includes`).
- `_data/blog.yml`: da lista flat `{name, href}` a una riga per lingua per categoria (12 righe totali); zero cambi alla logica di match esistente (`site.categories[page.category]`, `where: "name", category`).
- Nuovo include condiviso `_includes/i18n-alternates.html`: calcola le versioni sorelle della pagina corrente tramite `translation_key` in front matter, usato uniformemente sia per i post sia per le pagine (home/CV/Progetti/Contatti/categorie) — niente prefix-swap dell'URL, dato che con slug tradotti (es. `/it/progetti/` vs `/en/projects/`) la sola sostituzione del prefisso `/it|en/` non basta più. Riusato sia da `head.html` (tag `hreflang`) sia da `nav.html` (switcher IT/EN visibile).
- `_config.yml`: nuova chiave `default_lang` (lingua di fallback quando una pagina/post non imposta `lang`) invece di ripetere il valore hardcoded in ogni template.
- Blog IT resta paginato (`/it/blog/pagina:num/`, unico consumer di `jekyll-paginate` nel sito — il plugin supporta un solo indice paginato per l'intero sito). EN non è paginato per ora: volume iniziale basso, si aggiungerà paginazione se/quando servirà.
- Ricerca interna (`search.json`/`search.js`): aggiunto un campo `lang` per ogni voce, filtro sulla lingua della pagina corrente.
- Post correlati (`_layouts/post.html`): il match ora richiede anche `post.lang == page.lang`, per non suggerire un articolo in un'altra lingua come "correlato".

### Fuori scope (intenzionale)

- Nessuna traduzione retroattiva dei 23 post esistenti.
- `disclaimer.md`/`privacy.md` restano solo in italiano (spostati sotto `/it/about/...` per coerenza di struttura, con redirect dagli URL precedenti) — testo legale/regolatorio specifico per l'Italia.
- `feed.xml` resta un unico feed globale bilingue misto.

## [2.0.1] - 2026-08-13 — Ricerca interna potenziata

### Ricerca interna potenziata

- `search.json` ora indicizza anche le pagine di contenuto (CV, Progetti, Contatti, pagine legali, indice blog, pagine categoria), non solo i post del blog, e porta con sé tag/categorie oltre a titolo e descrizione.
- Corretto un bug latente: i valori venivano inseriti nel JSON senza escaping (una virgoletta doppia in un titolo avrebbe rotto silenziosamente il file); ora si usa il filtro `jsonify` di Liquid.
- `search.js`: la query viene spezzata in parole con match "AND" su tutti i campi (titolo, descrizione, tag, categorie) invece della frase esatta su solo titolo/descrizione; punteggio semplice che privilegia i match nel titolo, risultati ordinati per rilevanza invece che per ordine cronologico, estratto (descrizione) mostrato sotto ogni risultato.
- **Bug fix — build rotta su GitHub Pages**: la pipeline "Deploy from a branch" builda con Jekyll 3.10.0 (gem `github-pages`), che non supporta `where_exp` con condizioni multiple in `or` usato per filtrare le pagine da indicizzare. Sostituito con tre `where` singoli (uno per layout) uniti via `concat` — sintassi base, stabile su qualunque versione di Jekyll.

## [2.0.0] - 2026-08-12 — Ricostruzione completa del sito

### Contesto

Il tema precedente (derivato da [Jalpc](https://github.com/jarrekk/Jalpc): Bootstrap 3, jQuery, layout one-page a scroll) è stato sostituito da zero con un tema scritto interamente per questo sito: nessuna dipendenza da framework CSS/JS di terze parti, nessuna pipeline di build front-end, palette e componenti propri. Il lavoro è stato svolto sul branch `redesign-2026`, con [Claude Code](https://claude.com/claude-code) come collaboratore — la serie di articoli "Il nuovo sito" (parti [1](https://cristiancastellari.it/blog/progetti-personali/il-nuovo-sito-parte-1-perche-ripartire-da-zero/), [2](https://cristiancastellari.it/blog/progetti-personali/il-nuovo-sito-parte-2-i-bug-nascosti-in-un-sito-nuovo/), [3](https://cristiancastellari.it/blog/progetti-personali/il-nuovo-sito-parte-3-le-copertine-che-si-adattano-al-tema/), [4](https://cristiancastellari.it/blog/progetti-personali/il-nuovo-sito-parte-4-le-ultime-finiture/)) racconta il processo per esteso.

**Vincolo rispettato al 100%: permalink invariati.** Ogni post del blog e ogni pagina categoria mantiene esattamente lo stesso URL del sito precedente (verificato per diff completo dell'elenco URL generato, ripetuto più volte durante il lavoro) — nessun impatto sull'indicizzazione Google.

### Stack e architettura

- Via Bootstrap 3, jQuery e tutti i plugin jQuery (metismenu, jquery-slimscroll, peity, wowjs, particles.js, pace-progress, gritter), Chart.js, l'intera pipeline npm di build (`build/`, `package.json`, bundle compilati) — CSS compilato nativamente da Jekyll/Sass, zero JavaScript di terze parti.
- Icone tramite [Fork Awesome](https://forkaweso.me/) (già vendorizzato nel repo, mai collegato prima), più alcune icone SVG inline scritte a mano per i loghi non presenti nel set (X/Twitter, Bluesky — entrambi rebrand successivi al 2016).
- Design system proprio in `_sass/_tokens.scss`: palette a custom property CSS, tema chiaro/scuro/automatico a 3 stati (`prefers-color-scheme` + override esplicito via `[data-theme]`, persistente fra le pagine tramite `localStorage`).
- Struttura multi-pagina: Home, CV (`/cv/`), Progetti (`/progetti/`), Blog (`/blog/` + pagine categoria), Contatti (`/contatti/`) — al posto della singola pagina a scroll infinito.

### Contenuti

- Competenze e timeline di carriera aggiornate (in `_data/index/skills.yml` e `_data/index/careers.yml`), competenze raggruppate per area invece del radar Chart.js.
- Categorie del blog riorganizzate e rinominate per un taglio più tecnico: **Kace**, **Filosofia di Lavoro**, **Strumenti**, **Infrastruttura & Sistemi**, **Fuori dall'Ufficio**, **Progetti Personali** (rimossa la categoria WordPress e un post di test senza contenuto reale).
- `/blog/`: aggiunto un indice di categorie navigabile con conteggio articoli, e paginazione ogni 15 post (`jekyll-paginate`).
- Bottoni di condivisione (`social.html`) riscritti: link aggiornati (X al posto di Twitter, endpoint LinkedIn corrente, Reddit su https, tutti i parametri con `url_encode`), aggiunti Bluesky/WhatsApp/Telegram, colori di brand per icona con hover a colore pieno.
- Copertine dei post con tecnica theme-adaptive: due immagini per articolo (una per tema chiaro, una per scuro), scelta puramente via CSS senza JavaScript.

### Bug corretti durante la ricostruzione

- Tema chiaro/scuro che non persisteva navigando fra le pagine su Brave (il fix via `<head>` inline veniva bloccato dagli shield privacy del browser); risolto rendendo `theme.js` autosufficiente.
- Sottolineatura CSS dei link che "sanguinava" nei bottoni/card annidati in blocchi di prosa (bottone CV, card Contatti) — regola `.prose a` troppo generica, corretta con esclusioni esplicite.
- Pillole categoria sulle card dei post che puntavano a URL inesistenti dopo la rinomina delle categorie (logica che indovinava l'URL dal nome invece di leggerlo da `_data/blog.yml`).
- `jekyll-paginate`: quattro pagine che scrivevano tutte sullo stesso file di destinazione, causato da un `permalink:` esplicito in front matter che aveva priorità assoluta sulla riassegnazione di `Page#dir` fatta dal plugin.
- Voce di menu "Blog" che non portava a `/blog/` cliccandoci sopra direttamente (link e toggle del sottomenu condividevano lo stesso elemento).
- Box commenti Disqus che restava vuoto al primo caricamento (senza il cookie `cookiebar` già presente, il parsing del cookie lanciava un'eccezione non gestita che interrompeva l'intero script).
- Card statistiche GitHub (stelle/fork) che andavano a capo per pochi pixel nella pagina Progetti; risolto allargando leggermente il container generale (1280→1360px) e riducendo il padding delle pillole statistiche.
- Hero della home page: spazio vuoto crescente fra testo e foto a schermi larghi (causato da `justify-content: space-between` su un contenitore a piena larghezza), corretto con un gruppo testo+foto compatto ancorato allo stesso margine delle sezioni sottostanti.

### Verifiche eseguite

- Confronto completo dell'elenco URL generati fra `master` (sito precedente) e `redesign-2026`, ripetuto a più riprese: zero permalink di post/categorie rimossi o modificati.
- Diff di `sitemap.xml` e `feed.xml` fra le due build.
- Build Jekyll pulita e verifica visiva (screenshot headless) su entrambi i temi colore, ad ogni modifica rilevante.

## [1.1.0] - 2026-08-12 — Manutenzione dipendenze sul vecchio tema

### Contesto

Il sito non veniva ricompilato da capo dal 2019: gli asset compilati (`static/assets/app-*.min.css/js`) erano congelati a quella data, mentre negli anni Dependabot ha continuato ad alzare le versioni dichiarate in `package.json` (Bootstrap 3→5, Chart.js 2→4, Font Awesome 4→5) senza che nessuno rieseguisse mai `npm run build`. Il sito pubblicato funzionava solo perché usava i vecchi bundle del 2019, non le dipendenze effettivamente dichiarate. Aggiornando i pacchetti e ricompilando per la prima volta dopo anni, sono emersi diversi bug dormienti dovuti a questo disallineamento.

### Aggiornamento dipendenze Ruby / Jekyll

- **Jekyll**: `4.2.2` → `4.4.1`. La 4.2.2 non era compatibile con Ruby 3.4 (mancavano `csv`/`bigdecimal` come dipendenze esplicite) e usava Liquid 4.0.3, che chiamava `String#tainted?`, rimosso da Ruby 3.2+.
- **Liquid**: aggiornato a `4.0.4` (fix del problema `tainted?`).
- **wdm** (watcher directory su Windows): vincolo rilassato da `~> 0.1.0` a `>= 0.1.0`, risolvendosi a `0.2.0`.
- Aggiunte dipendenze esplicite `logger` e `bigdecimal`, richieste da Ruby 3.4+ ma non più incluse di default.
- Rack `2.2.23` → `3.2.6`, Sass converter passato da `sassc`/libsass a `sass-embedded` (dart-sass) — verificato output CSS equivalente (differenze solo cosmetiche: `black`→`#000`, virgolette, BOM).
- `Gemfile.lock` rigenerato e coerente con l'ambiente Ruby 3.4 / Bundler 2.7.1 in uso.

### Aggiornamento dipendenze npm

- **Rimossi 9 pacchetti "morti"**, mai referenziati da nessun file del progetto (verificato con grep sull'intero repo), probabile residuo di vecchi `npm audit fix` che li avevano aggiunti come dipendenze dirette invece di usare `overrides`: `@npmcli/arborist`, `hosted-git-info`, `jsprim`, **`npm`** (il gestore pacchetti stesso, elencato per errore come dipendenza del progetto), `atob`, `purify-css`, `y18n`, `yargs-parser`, `popper.js`, `tar` (duplicato in `dependencies` e `devDependencies`, anch'esso inutilizzato).
- `colors` spostata da `dependencies` a `devDependencies` (serve solo allo script di build, non al sito pubblicato).
- **Vulnerabilità npm: 25 → 0** (`npm audit`), grazie soprattutto alla rimozione dei pacchetti morti; le 2 residue (`brace-expansion`, `minimatch`, transitive di `shelljs`) risolte con `npm audit fix`.
- Pacchetti installati: 431 → 40.
- Bootstrap e Chart.js aggiornati alle ultime versioni compatibili entro i rispettivi major.
- **jQuery lasciato a `3.7.1` intenzionalmente**: `metismenu@3.1.0` dichiara una peer-dependency su jQuery ≥4, ma bumpare jQuery a v4 rischierebbe di rompere `jquery-slimscroll`/`peity`/script custom del tema — non vale il rischio su un sito prossimo alla sostituzione.

### Bug fix — layout rotto (Bootstrap)

Il bundle CSS committato era compilato con **Bootstrap 3.4.1**; il markup dell'intero tema (`navbar-default`, `.features`, `col-lg-*`, ecc. in tutti i `_layouts`/`_includes`) è scritto per Bootstrap 3. `package.json` dichiarava però `^5.0.0` da anni (mai testato con una ricompilazione reale).

- `package.json`: `bootstrap` riportato a `^3.4.1`, coerente con il markup effettivo del tema.
- **Nota di sicurezza**: Bootstrap 3.4.1 è l'ultima release della serie 3 (EOL, nessuna patch futura) e porta con sé 2 vulnerabilità XSS moderate note in Popover/Tooltip/attributi `data-*` (nessun fix disponibile). Rischio pratico basso: il sito non inietta mai contenuto utente in tooltip/popover/data-*. Rischio accettato in attesa della sostituzione del sito con una nuova implementazione moderna.

### Bug fix — grafico radar delle competenze non visibile

`_includes/sections/skills.html` usava la sintassi di configurazione **Chart.js v2** (`options.scale`, `options.legend` in cima all'oggetto), incompatibile con Chart.js v4 (che richiede `options.scales.r` e `options.plugins.legend`).

- Aggiornata la sintassi nello snippet Liquid/JS alla API Chart.js v4, mantenendo la libreria aggiornata (`4.5.1`) invece di tornare a una versione EOL.

### Bug fix — bundle JavaScript vuoto/corrotto

`build/build.js` passava l'elenco dei path dei file direttamente a `UglifyJS.minify()`, assumendo che li leggesse da disco. **uglify-js 3.x ha cambiato API**: non fa più I/O su file, tratta ogni stringa dell'array come codice sorgente letterale. Il risultato era un bundle da 228 byte contenente i path stessi interpretati come espressioni JS (divisioni), invece di jQuery/Bootstrap/Chart.js/ecc. Il bug era presente da quando `uglify-js` era stato aggiornato alla v3 (anni fa), ma dormiente perché `npm run build` non veniva più eseguito dal 2019.

- `build/build.js`: `compressjs()` ora legge esplicitamente il contenuto di ogni file (`fs.readFileSync`) e passa a UglifyJS un oggetto `{filename: sorgente}`; aggiunto anche il controllo di `result.error` (prima ignorato silenziosamente).
- `build/files.conf.js`: corretto il path di Chart.js da `node_modules/chart.js/dist/Chart.js` (build ESM nella v4, matchato per caso solo per l'insensibilità al maiuscolo/minuscolo di Windows; su Linux/GitHub Pages non sarebbe nemmeno stato trovato) a `node_modules/chart.js/dist/chart.umd.js` (build UMD corretta, espone `window.Chart`).

### Bug fix — icone mancanti (Font Awesome)

`build/files.conf.js` referenziava `node_modules/components-font-awesome/css/font-awesome.css`, file che **non esiste più** in Font Awesome 5.9.0 (installato da tempo ma mai ricompilato): la 5.x ha ristrutturato i CSS in `all.css`, `v4-shims.css`, ecc. Il file mancante veniva ignorato silenziosamente da CleanCSS, lasciando tutte le icone (`fa fa-xxx`) senza font.

- `build/files.conf.js`: sostituito il path mancante con `node_modules/components-font-awesome/css/all.css` + `css/v4-shims.css` (lo shim che mappa i vecchi nomi classe FA4, usati in tutto il tema, alle icone FA5).
- `build/build.js`: aggiunta copia dei webfont (`node_modules/components-font-awesome/webfonts/*` → `static/webfonts/`), path richiesto dai riferimenti relativi `../webfonts/...` nel CSS di Font Awesome 5 rispetto al bundle compilato in `static/assets/`.

### Asset rigenerati

- `static/assets/app-<data>.min.css`, `app-<data>.min.js`, `blog-<data>.min.js`, `i18-<data>.min.js` ricompilati (i vecchi file datati `20190620` sono stati rimossi, come da comportamento normale dello script di build).
- Nuova cartella `static/webfonts/` con i font Font Awesome 5.

### Verifiche eseguite

- Build Jekyll pulita, confronto contenuto pre/post aggiornamento su tutte le pagine generate.
- Tutti i 10 permalink dei post del blog (`/blog/<categoria>/<slug>/`) invariati — nessun rischio per l'indicizzazione Google.
- Sitemap, feed RSS, pagine legali (`/about/disclaimer/`, `/about/privacy/`) generate correttamente.
- Server locale (`bundle exec jekyll serve`) testato manualmente in browser dall'utente: layout, timeline carriera, icone e grafico radar confermati funzionanti dopo i fix.

### Problemi noti, non risolti (pre-esistenti, fuori scope)

- `npm run dev` punta a `build/dev-server.js`, file inesistente nel repo — script già rotto prima di questo intervento.
- `build/files.conf.js` referenzia ancora `fork-awesome/css/fork-awesome.min.css` con un path relativo mai stato corretto (mancava già nel bundle del 2019): riferimento morto, nessuna icona del tema dipende da Fork Awesome, lasciato invariato.
- Bootstrap 3.4.1 è EOL: la migrazione del tema a Bootstrap 5 (ristrutturazione di classi in tutti i `_layouts`/`_includes`/`_sass`) è rimandata alla ricostruzione del nuovo sito.
