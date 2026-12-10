# MediCare — Laboratorul 3

Aplicație Flutter care încarcă asincron date medicale dintr-un fișier JSON local și gestionează lista medicilor prin Cubit (`flutter_bloc`).

## Funcționalități

- încărcare asincronă din `assets/data/medicare_data.json`;
- stări `Loading`, `Success`, `Empty` și `Error`;
- căutare după nume sau specialitate;
- filtrare după specialitate;
- sortare după distanță, nume, rating sau favorite;
- adăugare și eliminare din favorite;
- navigare la pagina de detalii a medicului;
- selectarea datei și orei programării;
- componente UI reutilizabile și design responsive.

## Structura proiectului

```text
lib/
├── core/theme/              # culori și temă
├── data/models/             # modelele datelor JSON
├── data/repositories/       # încărcarea asincronă a JSON-ului
├── logic/doctors/           # Cubit și stările aplicației
├── presentation/screens/    # ecranele aplicației
├── presentation/widgets/    # componente UI reutilizabile
├── app.dart
└── main.dart
```

## Rulare

```bash
flutter pub get
flutter run
```

## Verificare

```bash
flutter analyze
flutter test
```
