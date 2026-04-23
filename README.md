# Elokuvakirjasto

Opinnäytetyötäni varten Clauden avulla rakennettu mobiilisovellus oman elokuvakokoelman hallintaan. Sovelluksella voit tallentaa fyysisen elokuvakokoelmasi tiedot yhteen paikkaan ja selata niitä helposti.

## Ominaisuudet

- Lisää, muokkaa ja poista elokuvia kokoelmastasi
- Tallenna elokuvista seuraavat tiedot:
  - Nimi ja julkaisuvuosi
  - Ohjaaja(t)
  - Pääosa-näyttelijät
  - Genre(t)
  - Formaatti (esim. Blu-ray, DVD)
  - Kesto
  - Kieli ja tekstitykset
  - Kansikuva (URL-osoitteella)
  - Kokoelma (esim. trilogia)
- Tiedot tallennetaan paikallisesti laitteelle

## Teknologiat

- [Flutter](https://flutter.dev/) / Dart
- SQLite paikallinen tietokanta ([sqflite](https://pub.dev/packages/sqflite))

## Asennus

Varmista että sinulla on Flutter asennettuna: [flutter.dev/get-started](https://docs.flutter.dev/get-started/install)

```bash
git clone https://github.com/alhajsa/elokuvakirjasto.git
cd elokuvakirjasto
flutter pub get
flutter run
```

## Projektin rakenne

```
lib/
├── main.dart                    # Sovelluksen käynnistyspiste
├── models/
│   └── movie.dart               # Elokuvan tietomalli
├── database/
│   └── database_helper.dart     # Tietokantaoperaatiot
└── screens/
    ├── movie_list_screen.dart   # Elokuvalista
    ├── movie_details_screen.dart # Elokuvan tiedot
    └── add_edit_movie_screen.dart # Lisää / muokkaa elokuvaa
```

## Tekijä

Sari Alhajärvi
