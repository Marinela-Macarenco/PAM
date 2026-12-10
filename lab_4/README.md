# MediCare — Laboratorul 4

Aplicație Flutter care păstrează designul MediCare și preia datele prin două servicii REST API. Răspunsurile HTTP sunt decodificate din JSON și transformate în entități de domeniu folosind serializare manuală.

## Cerințe implementate

- cereri HTTP `GET` cu pachetul `http`;
- două endpointuri REST pentru feed și detaliile programării;
- serializare și deserializare JSON prin `fromJson()` și `toJson()`;
- Clean Architecture: `presentation`, `domain`, `data`;
- dependency injection din `main.dart`;
- operații asincrone și încărcarea în paralel a endpointurilor;
- stări `Loading`, `Success`, `Empty` și `Error` prin Cubit;
- retry prin butonul „Încearcă din nou”;
- căutare, filtrare, sortare și favorite;
- navigare la detalii și componente UI reutilizabile;
- teste pentru HTTP, serializare, Cubit și interfață.

## Endpointuri

```text
GET https://test-api-jlbn.onrender.com/lab2026/v2/feed
GET https://test-api-jlbn.onrender.com/lab2026/v2/feed/details
```

## Structura Clean Architecture

```text
lib/
├── core/                         # temă și erori comune
├── data/
│   ├── datasources/              # comunicarea HTTP
│   ├── models/                   # fromJson, toJson și maparea în entități
│   └── repositories/             # implementarea repository-ului
├── domain/
│   ├── entities/                 # obiectele independente de Flutter/HTTP
│   ├── repositories/             # contractele abstracte
│   └── usecases/                 # operațiile aplicației
└── presentation/
    ├── cubit/                    # starea și logica interfeței
    ├── screens/                  # ecranele
    └── widgets/                  # componente reutilizabile
```

## Fluxul datelor

```text
UI → Cubit → Use Case → Repository → Remote Data Source → REST API
UI ← State ← Entity  ← Repository ← JSON Model        ← JSON
```

## Rulare

```bash
flutter pub get
flutter run -d emulator-5554
```

## Verificare

```bash
flutter analyze
flutter test
```
