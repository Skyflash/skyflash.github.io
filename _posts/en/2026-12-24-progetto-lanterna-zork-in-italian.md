---
title: "Progetto Lanterna: the Zork adventures, finally in Italian"
layout: post
date: '2026-12-24 00:05:00'
description: "Zork I and Zork II translated into Italian and free to play in the browser or as an app, with a parser that understands everyday Italian, a map that draws itself and Amiga-style pixel art for every location. How Progetto Lanterna started and how we built it."
intro: "In 2025 Microsoft released the original source code of the Zork trilogy under the MIT licence. For Italians who had played it with a dictionary next to the keyboard, or never played it at all because it was all in English, this was the chance we had been waiting forty years for: translating the game from the inside, line by line, and bringing it back to life in Italian."
image: "/static/assets/img/blog/progetto-lanterna/copertina-facebook.jpg"
lang: en_US
categories:
- Personal Projects
keywords: progetto lanterna, zork, zork in italian, italian zork, text adventures, interactive fiction, infocom, zork i, zork ii, zil, zilf, z-machine, parser, rust, webassembly, claude code
tags:
- zork
- text adventures
- retrogaming
- claude-code
- ai
- open-source
- rust
permalink: "/en/blog/personal-projects/:title/"
translation_key: progetto-lanterna
icon: fa-fire
---

There was a time when a video game could be made of nothing but words. The game told you where you were, you typed what you wanted to do, and your imagination drew everything else. Zork, released for home computers in three parts between 1980 and 1982, is where that world began: a white house at the edge of a forest, a trapdoor under a rug and, below it, an entire underground empire to explore.

In Italy, though, those words were in English. People played with a dictionary open next to the keyboard, trying verbs at random until the game understood, and some puzzles stayed unsolved for weeks just because the right word was missing. [Progetto Lanterna](https://progettolanterna.com/) ("Project Lantern") exists to give those games back to the people who never got to enjoy them all the way through, and to let those who weren't around back then discover them.

<img class="post-image" src="{{ '/static/assets/img/blog/progetto-lanterna/cover.png' | relative_url }}" alt="West of House, the first location of Zork I, in 32-colour pixel art: a green meadow in front of the white house with dark shutters and the front door boarded up, the mailbox in the foreground on the left and the forest all around">

* TOC
{:toc}

## Why now

Translating a game like this without its source code is archaeology. You can change the sentences inside the game file, but not the logic, and a half-translated text adventure, one that answers in Italian but only understands English, is no use to anyone.

In 2025 Microsoft, which now owns the Infocom catalogue, published the original source of Zork I, II and III under the MIT licence. It is written in ZIL, the language Infocom's programmers used, and thanks to ZILF, a modern compiler built by enthusiasts, it can be recompiled. That means the game can be translated from the inside: the text, but also the vocabulary and the parser, the part of the program that reads what you type and tries to make sense of it.

This is not the first time I have translated a game. More than twenty years ago I worked on the [Italian translation of Morrowind]({{ '/it/blog/fuori-ufficio/la-traduzione-di-morrowind-e-bloodmoon/' | relative_url }}) (post in Italian) with the ITP team, starting with the tutorial. Back then everything was done by hand, file by file. This time I had Claude Code beside me.

## Recompile before you translate

Work started at the beginning of December, and the first step had nothing to do with Italian. Before changing a single word I wanted to be sure I could recompile the three games and get exactly the games from 1980.

Playing them also needed an interpreter, the program that runs Infocom games. The existing ones are excellent, but we wrote our own from scratch in Rust, with no external dependencies, so that we could control every detail and run it anywhere: in a terminal, in the browser through WebAssembly, and as an app. In the browser it weighs about 124 KB.

With the interpreter ready, the three recompiled Zorks start up and behave like the originals. For Zork I and Zork II we wrote a full walkthrough, a game played to 350 and 400 points, which is replayed from start to finish after every change: if any answer differs from the original, the test flags it. Along the way we also found a small bug in Infocom's source for Zork II, which the old compiler had let through without a word.

## A parser that understands Italian

Translating the text is half the job. The other half, the one that makes the game actually playable, is teaching it how Italians write. Zork's English is easy on a parser: "take lamp", "open mailbox", verb and object. Italian is not:

1. there are articles, and prepositions merged with them: *nel* (in the), *sul* (on the), *dalla* (from the), *col* (with the);
2. there are apostrophes, as in *l'ascia* (the axe), and accents, which people often skip on the keyboard;
3. the same verb can arrive as an imperative, an infinitive or in the first person: *prendi*, *prendere*, *prendo*;
4. pronouns attach to the end of verbs, as in *prendilo* (take it), *accendila* (light it) or *dammi* (give me).

The game now understands all of this, and it still accepts English commands for those who have had them in their fingers for forty years. The full Zork I walkthrough also exists with Italian commands, deliberately mixing imperatives, infinitives and first persons, and it has to produce exactly the same answers as the English one.

For proper names we kept the ones Italian players already knew from the manual of the time: the tyrant who paid for the dam is still Lord Stoltonio Testapiatta l'Eccessivo (Lord Dimwit Flathead the Excessive), and east of the canyon rise the Monti Testapiatta, the Flathead Mountains.

<img class="post-image" src="{{ '/static/assets/img/blog/progetto-lanterna/partita.jpg' | relative_url }}" alt="A game of Zork I on the Progetto Lanterna site, MS-DOS theme: on the left the Italian commands, apri la cassetta, nord, est, apri la finestra, entra, prendi il sacchetto, with the game's answers up to the description of the kitchen; on the right the illustration of the white house's kitchen and, below it, the automatic map with the four locations visited">

## In the browser, on your phone, even offline

The site went live on 8 December, and Zork I can be played straight from the browser: nothing to install, it starts in a moment and it works without a connection too. On phones and tablets it can be installed as an app.

While we were at it, we added a few comforts we did not have in the eighties:

- a **map** that draws itself as you explore, and is saved together with your game;
- **hints**, written by us, that only appear for places you have already visited and give one clue at a time, so they do not spoil the puzzle;
- **saves** in the browser, or in a file you can pick up on another computer;
- **period themes**: green phosphor, amber, teleprinter paper, and then Amiga, Commodore 64, MS-DOS and ZX Spectrum, each with the game's title drawn the way that machine would have shown it.

## A picture for every location

The original Zorks had no graphics, and they can still be played as pure text: one button hides the pictures. But an illustration for every location, in the style of the computers of the time, felt like the right way to draw in people who have never played a text adventure.

Every image is original, created specifically for the project from the location's description in the game: nothing taken from stock sites, the original boxes or other games. A script of ours then reduces it to 320×180 pixels with the colour palette of a machine of the era. In dark places you only see what your lantern lights up, and if the lantern is off you see nothing. Zork I has 78 illustrations covering all 110 locations of the game: where two places are the same, like the rooms of the maze or stretches of forest, they share the picture.

At first the images used the 16 fixed colours of an EGA card, the one in early-eighties PCs, with plenty of dithering. On 19 December they moved to the Amiga style: each image picks its own 32 colours out of the machine's 4096, the way artists did at the time. The difference is obvious straight away, here with Aragain Falls, before and after.

<img class="post-image" src="{{ '/static/assets/img/blog/progetto-lanterna/ega-amiga.png' | relative_url }}" alt="Aragain Falls from Zork I in two versions side by side: on the left in 16 EGA colours, with sky and water made of dots and heavy dithering; on the right in 32 Amiga-style colours, with the rainbow over the falls, the orange rock of the canyon and the blue water much smoother">

It shows most underground: the rock of the caves, the wood of the house, the water of the river and the light of the lantern are softer and easier to read.

<img class="post-image" src="{{ '/static/assets/img/blog/progetto-lanterna/galleria.png' | relative_url }}" alt="Four Zork I illustrations in 32 colours: the living room of the white house with the boarded-up door, the trophy case and the rug; Flood Control Dam #3 in a vast cavern lit by lamp posts; the Entrance to Hades, a stone portal with its gate open and spirits floating inside; the rainbow you can walk across above the falls">

<img class="post-image" src="{{ '/static/assets/img/blog/progetto-lanterna/egypt-room.png' | relative_url }}" alt="The Egyptian Room from Zork I in 32 colours: a stone hall with walls covered in Egyptian paintings, a staircase going up on the left and the warm light of the lantern on the flagstone floor">

## Zork II, and then Zork III

<img class="post-image" src="{{ '/static/assets/img/blog/progetto-lanterna/zork2-titolo.png' | relative_url }}" alt="The Zork II title in pixel art: ZORK II in large carved gold letters on a starry night-blue sky, below it Lo Stregone di Frobozz and In italiano, then the lit lantern with progettolanterna.com and Gioca gratis nel browser (play free in your browser), all inside a blue and gold frame">

On 16 December Zork II arrived, *Lo Stregone di Frobozz* (The Wizard of Frobozz), fully translated and completable at 400 out of 400 points. The Wizard kept us busy: all his spells start with F, and they had to stay that way in Italian too. They became Fifa (Fear), Frana (Fall), Fluttua (Float), Fiammifugo (Fireproof) and the rest, and if you learn a few you can try casting them yourself. The magic spheres stayed *palantir*, because the name points straight to The Lord of the Rings and it would have been a shame to lose it.

The Zork II illustrations are in progress, this time in 64 colours, and are not in the game yet. These are the first ones, all from the opening area: inside the barrow where the adventure begins, the plank bridge over the stream, the great cavern and the ford.

<img class="post-image" src="{{ '/static/assets/img/blog/progetto-lanterna/zork2-galleria.png' | relative_url }}" alt="Four Zork II illustrations in 64 colours: the inside of a barrow made of large stone slabs with a greenish passage at the end; a bridge of planks and ropes over a chasm in a bluish cavern; a great cavern full of stalactites and stalagmites, with turquoise glints on the ceiling; a ford of flat stones across a stream, in front of a stone doorway">

Then it will be the turn of Zork III, *Il Signore del Sotterraneo* (The Dungeon Master), which will complete the trilogy.

## What Claude did, what I did

The method is the same as in my other projects. Claude Code wrote the interpreter, the Italian parser and the site, did the first translation of the text, wrote the walkthroughs and the tests, and each time brought me the choices to make. I played, I reread, I decided.

In a job like this the decisions are countless, and hardly ever technical. How do you translate a pun that works in English and not in Italian? Should the spell names stay in English or become Italian?

The project is amateur, non-profit and not affiliated with Microsoft, Activision or Infocom. The code, like the original sources, is under the MIT licence, and it is [on GitHub](https://github.com/progetto-lanterna/progetto-lanterna).

## Pass the lantern

If you played Zork back then, I would love to know what it was like: maps drawn by hand in a notebook, a friend who had already finished it and would not tell you anything? If you speak Italian, or are learning it, try [opening the mailbox](https://progettolanterna.com/zork1/) and tell me where you got lost. And if you have ever translated a game with a parser into a language that is not English, I am curious how you dealt with it. Text adventures have always been played this way, together, swapping tips. News about the project goes on its [Facebook page](https://www.facebook.com/progettolanterna), which is also the right place to tell the story of your game.
