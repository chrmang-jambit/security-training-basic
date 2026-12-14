# security-training

## Übung 1: Footprinting

Seite 15

Wie kann man Informationen über eine Firma sammeln, ohne in deren Logs
aufzutauchen?

## Übung 2: Score Board

Seite 23

Finde das Juice-Shop Score-Board.

### Spielregeln Juice Shop

* Nur die eigene Instanz angreifen (§ 202a ff. StGB - siehe Modul 00 Intro)
* Kein Blick in den Quellcode auf GitHub (zumindest nicht zuerst 😉)
* Fortschritt bleibt via Browser-Cookies erhalten
* „Danger Zone"-Challenges sind im Docker-Container deaktiviert

```bash
docker compose up -d juice-shop
```

## Übung 3: Baseline Scan

Seite 26

passiver Baseline Scan

```bash
docker compose run --rm zap-baseline
```

## Übung 4: Threat Modelling

Seite 43

Wege finden, in eine Firma einzudringen.

## Übung 5: aktiver Scan

Seite 55

```bash
docker compose run --rm zap-active
```

## Übung 6: sqlmap

Seite 60

Mit `sqlmap` alle Tabellen lesen:

```bash
docker compose run --rm sqlmap --answers="reduce=N" --tables
```

und anschließend die `Users` Tabelle:

```bash
docker compose run --rm sqlmap -T Users -C email,password --dump --start=1 --stop=3 --threads=4
```

## Übung 7: View Basket

Seite 77

## Übung 8: Admin Registration

Seite 78

## Übung 9: DOM XSS

Seite 84

## Übung 10: CORS-Finding einordnen

Seite 88

## Übung 11: /ftp - von Listing zum Backup

Seite 94

## Übung 12: Check am eigenen Projekt

Seite 133

## Übung 13: KI Analyse

Seite 145
