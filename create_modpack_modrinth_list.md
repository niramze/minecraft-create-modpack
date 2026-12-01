# Create + Steam 'n' Rails + VS2 Pack (Modrinth, curated)

Stand: 2026-04-03

## Zielbasis

- Minecraft: `1.20.1`
- Loader: `Fabric`
- Java: `17`

Warum genau diese Basis:

- Das ist aktuell die hoechste sinnvolle gemeinsame Basis fuer `Create 6`, `Steam 'n' Rails`, `Valkyrien Skies`, `Eureka`, `Clockwork` und die gewuenschten QoL-Mods auf Modrinth.
- Neuere Minecraft-Hauptversionen wuerden dir bei diesem Wunsch-Stack eher Kompatibilitaet kaputt machen als helfen.

## Kernstack (auf Client und Server)

- Create Fabric `6.0.8.1+build.1744-mc1.20.1`
  - https://modrinth.com/mod/create-fabric/version/HAqwA6X1
- Fabric API `0.92.7+1.20.1`
  - https://modrinth.com/mod/fabric-api/version/L6LGItxd
- Create: Steam 'n' Rails `1.7.1+fabric-mc1.20.1`
  - https://modrinth.com/mod/create-steam-n-rails/version/s6L4oIfv
- Valkyrien Skies `1.20.1-fabric-2.4.9`
  - https://modrinth.com/mod/valkyrien-skies/version/qByQbhLi
- Eureka! Ships! `1.20.1-fabric-1.5.4-beta.3`
  - https://modrinth.com/mod/eureka/version/EV3SzyJ8
- Clockwork `1.20.1-fabric-0.5.4.5`
  - https://modrinth.com/mod/create-clockwork/version/Lo6LhjpL

## VS / Fahrzeuge / Schiffe / Zuege (auf Client und Server)

- Create Railways Navigator `1.20.1-alpha-0.9.0-C6+2`
  - https://modrinth.com/mod/create-railways-navigator/version/KozSbhw6
- DragonLib `1.20.1-beta-3.0.24`
  - https://modrinth.com/mod/dragonlib/version/el2reT8k
- Create: Train Utilities `2.3.1`
  - https://modrinth.com/mod/create-trainutilities/version/pYnGzAVf
- Architectury API `9.2.14+fabric`
  - https://modrinth.com/mod/architectury-api

## Create Deko / Bauen / Copycats (auf Client und Server)

- Create: Copycats+ `2.2.2+mc.1.20.1-fabric`
  - https://modrinth.com/mod/copycats/version/WYmjbo0H
  - Das ist die beste Wahl fuer deinen Wunsch nach moeglichst vielen Copycat-Formen.
- Create Deco `2.1.1-1.20.1-Fabric`
  - https://modrinth.com/mod/create-deco/version/OHgy53E6
  - Hinweis: Der Changelog nennt explizit einen Fix fuer einen Crash mit `Create 6.0.8.1`.
- Create: Connected Fabric `1.1.13-mc1.20.1`
  - https://modrinth.com/mod/create-connected-fabric/version/dmO5o3UP
  - Der Projekttext nennt explizit Support fuer `Create 6.0` auf `1.20.1`.

## Karten / Info / Download-QoL

### Auf Client und Server empfohlen

- Jade `11.13.1+fabric`
  - https://modrinth.com/mod/jade/version/11.13.1%2Bfabric
  - Kann nur auf dem Client laufen, aber mehr Features funktionieren wenn der Server es auch hat.
- Jade Addons (Fabric) `5.5.1+fabric`
  - https://modrinth.com/mod/jade-addons-fabric/version/5.5.1%2Bfabric
  - Optional, aber sehr sinnvoll fuer mehr Overlay-Infos.
- JourneyMap `1.20.1-5.10.1-fabric`
  - https://modrinth.com/mod/journeymap/version/1.20.1-5.10.1-fabric
  - Reicht clientseitig, ist auf beiden Seiten aber ebenfalls okay.

### Nur Client

- Resourcify `1.7.0`
  - https://modrinth.com/mod/resourcify/version/qtwRLIcB
- Fabric Language Kotlin `1.13.4+kotlin.2.2.0`
  - https://modrinth.com/mod/fabric-language-kotlin/version/mccDBWqV
- Mod Menu
  - https://modrinth.com/mod/modmenu/

## Performance (sinnvoll fuer macOS Ventura)

### Auf Client und Server

- Lithium `mc1.20.1-0.11.4-fabric`
  - https://modrinth.com/mod/lithium
- ModernFix `5.25.2+mc1.20.1`
  - https://modrinth.com/mod/modernfix
- FerriteCore `6.0.1-fabric`
  - https://modrinth.com/mod/ferrite-core

### Nur Client

- Sodium `mc1.20.1-0.5.13-fabric`
  - https://modrinth.com/mod/sodium/version/OihdIimA
- Indium `1.0.36+mc1.20.1`
  - https://modrinth.com/mod/indium
  - Sodium 0.5.13 empfiehlt explizit Indium `1.0.36 oder neuer`.
- Entity Culling `1.9.2`
  - https://modrinth.com/mod/entityculling/version/iHtsk9Ad
- Dynamic FPS
  - https://modrinth.com/mod/dynamic-fps
- MacOS Input Fixes
  - https://modrinth.com/mod/macos-input-fixes
  - Fuer Ventura sehr sinnvoll.
  - Achtung: `Version 1.12` braucht `Fabric Loader 0.18.5+`.

## Installation ohne Aerger

### Client und Server in denselben `mods`-Ordner

- Create Fabric
- Fabric API
- Steam 'n' Rails
- Valkyrien Skies
- Eureka
- Clockwork
- Create Railways Navigator
- DragonLib
- Create: Train Utilities
- Architectury API
- Create: Copycats+
- Create Deco
- Create: Connected Fabric
- Lithium
- ModernFix
- FerriteCore
- Jade
- Jade Addons
- JourneyMap

### Nur auf den Client

- Resourcify
- Fabric Language Kotlin
- Mod Menu
- Sodium
- Indium
- Entity Culling
- Dynamic FPS
- MacOS Input Fixes

## Bewusst nicht im harten Basis-Set

Diese Mods habe ich absichtlich nicht in das erste Pflicht-Set gepackt, damit das Pack nicht an einer halbgaren Create-6-Kante scheitert:

- Create: Interactive
  - Die heute auffindbare `1.20.1`-Fabric-Version auf Modrinth nennt im Changelog nur `create patch f support`.
  - Eine neuere Modrinth-Version fuer `1.19.2` sagt sogar explizit `not create 6 though`.
  - Fuer ein Create-6-Pack ist das zu unsicher.
- Trackwork / Trackwork Refabricated (Fabric)
  - Ich konnte heute auf Modrinth fuer `Trackwork` klar eine `Create 6`-Linie auf Forge verifizieren, aber keine genauso klare Fabric-Linie, der ich fuer dein "keine Fehlermeldung"-Ziel vertrauen wuerde.
  - Deshalb nicht im strikten Basis-Set.
- Create: Pantographs & Wires
  - Es gibt inzwischen eine `1.20.1 Fabric`-Linie fuer `Create 6`, aber die moderne DragonLib-3-Linie ist aktuell `alpha`.
  - Wenn du sie unbedingt willst, nimm nach dem ersten erfolgreichen Teststart:
  - https://modrinth.com/mod/create-pantographs-and-wires/version/1.20.1-alpha-0.2.0-1-C6
  - Diese Version braucht DragonLib und passt besser zu der aktuellen CRN-Linie als die aeltere eingebettete Beta.
- Create: Bells & Whistles (Fabric 1.20.1)
  - Auf Modrinth sehe ich fuer `1.20.1` auf Forge explizit eine `Create v6`-Variante, fuer Fabric aber nur die deutlich aeltere `0.4.5+1.20.1-FABRIC`-Linie.
  - Fuer dein "keine Fehlermeldung"-Ziel ist das mir zu unsauber.
- Create: Extended Cogwheels
  - Die 1.20.1-Fabric-Version ist explizit an `Create 0.5.1.c` gekoppelt.
- Create: Design n' Decor
  - Es gibt 1.20.1-Fabric-Versionen, aber ich sehe in den heute geprueften Modrinth-Treffern keine klare Create-6-Bestaetigung.
  - Deshalb fuer Stabilitaet raus.
- Create: Interiors
  - In den heutigen Modrinth-Treffern sehe ich fuer 1.20.1 nur Forge, nicht die fuer dieses Pack noetige saubere Fabric/Create-6-Linie.

## Kurzfazit

Wenn du wirklich moeglichst viel Inhalt willst und trotzdem keinen offensichtlichen Versionssalat, dann ist diese Kombination die beste saubere Linie:

- Create `6.0.8.1`
- Steam 'n' Rails `1.7.1`
- VS2 `2.4.9`
- Eureka `1.5.4-beta.3`
- Clockwork `0.5.4.5`
- Copycats+ `2.2.2`
- Create Deco `2.1.1`
- Create: Connected Fabric `1.1.13`
- Railways Navigator `0.9.0-C6+2`
- Train Utilities `2.3.1`

Wenn du spaeter noch mehr draufpacken willst, dann bitte erst nach einem Teststart mit genau diesem Stand.
