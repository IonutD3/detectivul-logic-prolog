# 🕵️ Detectivul Logic Prolog

---

# 🇷🇴 Română

## 📌 Despre proiect

Detectivul Logic este un proiect software dezvoltat în Prolog, care utilizează programarea declarativă, inferența logică și backtracking-ul pentru rezolvarea automată a puzzle-urilor logice.

Aplicația funcționează ca un mic motor de raționament logic, capabil să analizeze comportamentul unor personaje, să verifice condiții logice și să identifice toate soluțiile posibile ale unei probleme.

## 🎯 Obiective

- Aplicarea conceptelor de programare logică.
- Reprezentarea cunoștințelor prin fapte și reguli.
- Implementarea unui mecanism de inferență logică.
- Utilizarea backtracking-ului pentru identificarea soluțiilor.
- Separarea datelor de algoritmul de rezolvare.
- Dezvoltarea unui sistem modular și extensibil.
- Verificarea corectitudinii prin teste automate.

## ⚙️ Funcționalități

- Reprezentarea zilelor săptămânii și a relațiilor temporale.
- Definirea dinamică a personajelor și a programelor de minciună.
- Suport pentru un număr variabil de personaje.
- Determinarea automată a comportamentului fiecărui personaj.
- Detectarea schimbărilor de comportament între două zile consecutive.
- Suport pentru trei tipuri de condiții logice:
  - `toti` – toate personajele trebuie să-și schimbe comportamentul.
  - `cel_putin_unul` – cel puțin un personaj trebuie să-și schimbe comportamentul.
  - `exact_unul` – exact un personaj trebuie să-și schimbe comportamentul.
- Validarea configurațiilor înainte de rezolvare.
- Identificarea tuturor soluțiilor posibile.
- Generarea rapoartelor pentru fiecare zi analizată.
- Explicarea comportamentului personajelor și a validității unei zile.
- Testare automată folosind PL-Unit.

## 🧠 Exemplul problemei inițiale

Puzzle-ul conține două personaje:

**Leul**
- Minte luni.
- Minte marți.
- Minte miercuri.
- Spune adevărul în celelalte zile.

**Unicornul**
- Minte joi.
- Minte vineri.
- Minte sâmbătă.
- Spune adevărul în celelalte zile.

Obiectivul este identificarea zilelor în care ambele personaje își schimbă comportamentul față de ziua precedentă.

Condiția utilizată este `toti`.

**Rezultatul așteptat:**

```prolog
Zile = [joi].
```

## 🏗️ Arhitectura proiectului

Proiectul este organizat modular, fiecare fișier având o responsabilitate bine definită.

```text
detectivul-logic-prolog/
│
├── src/
│   ├── zile.pl
│   ├── reguli.pl
│   └── rezolvitor.pl
│
├── exemple/
│   └── puzzle-uri.pl
│
├── teste/
│   └── teste.pl
│
└── README.md
```

### Descrierea modulelor

| Fișier | Responsabilitate |
|---|---|
| `zile.pl` | Definește zilele săptămânii și relațiile temporale. |
| `reguli.pl` | Determină comportamentul personajelor și schimbările acestuia. |
| `rezolvitor.pl` | Validează puzzle-urile, verifică regulile și generează soluțiile. |
| `puzzle-uri.pl` | Conține exemple de puzzle-uri configurate. |
| `teste.pl` | Conține testele automate. |

## 🛠️ Tehnologii utilizate

- **Prolog** – limbajul de programare utilizat pentru implementarea motorului logic.
- **SWI-Prolog** – mediul de execuție.
- **PL-Unit** – framework pentru testarea automată.

### Concepte informatice demonstrate

- Programare declarativă.
- Programare logică.
- Reprezentarea cunoștințelor.
- Fapte și reguli logice.
- Inferență logică.
- Backtracking.
- Negare prin eșec.
- Predicate și recursivitate.
- Modularizarea aplicațiilor.
- Validarea datelor.
- Testare automată.

## 💻 Instalare și configurare

### Cerințe

- SWI-Prolog instalat.
- Git (opțional, pentru clonarea repository-ului).

Descarcă SWI-Prolog:

https://www.swi-prolog.org/

### Clonarea repository-ului

```bash
git clone https://github.com/IonutD3/detectivul-logic-prolog.git
```

Intră în directorul proiectului:

```bash
cd detectivul-logic-prolog
```

### Încărcarea modulelor

Pornește SWI-Prolog din directorul principal și execută:

```prolog
?- [src/rezolvitor].
?- [exemple/puzzle-uri].
```

## ▶️ Exemple de utilizare

### 1. Rezolvarea puzzle-ului inițial

```prolog
?- puzzle_uri:puzzle_initial(P),
   rezolvitor:solutii(P, Zile).
```

Rezultat:

```prolog
Zile = [joi].
```

### 2. Condiția: cel puțin un personaj

```prolog
?- puzzle_uri:puzzle_cel_putin_unul(P),
   rezolvitor:solutii(P, Zile).
```

Rezultat:

```prolog
Zile = [luni, joi, duminica].
```

### 3. Condiția: exact un personaj

```prolog
?- puzzle_uri:puzzle_exact_unul(P),
   rezolvitor:solutii(P, Zile).
```

Rezultat:

```prolog
Zile = [luni, duminica].
```

### 4. Puzzle cu trei personaje

```prolog
?- puzzle_uri:puzzle_trei_personaje(P),
   rezolvitor:solutii(P, Zile).
```

Rezultat:

```prolog
Zile = [joi].
```

### 5. Verificarea unei zile

```prolog
?- puzzle_uri:puzzle_initial(P),
   rezolvitor:zi_valida(P, joi).
```

Rezultat:

```prolog
true.
```

### 6. Explicarea unei soluții

```prolog
?- puzzle_uri:puzzle_initial(P),
   rezolvitor:explica_zi(P, joi).
```

Exemplu de rezultat:

```text
Analiza zilei: joi
Ziua precedenta: miercuri

leu: azi = adevar, ieri = minte, schimbare = da

unicorn: azi = minte, ieri = adevar, schimbare = da

Conditie: toti
Rezultat: ZI VALIDA
```

## 🧪 Testare

Proiectul include teste automate pentru verificarea funcționalităților principale.

Testele acoperă:

- Existența și succesiunea zilelor săptămânii.
- Determinarea comportamentului personajelor.
- Validarea structurii puzzle-urilor.
- Verificarea condițiilor logice.
- Identificarea soluțiilor corecte.
- Gestionarea configurațiilor invalide.
- Generarea rapoartelor de analiză.

### Executarea testelor

În SWI-Prolog:

```prolog
?- [teste/teste].
```

Apoi:

```prolog
?- run_tests.
```

## 📚 Scop educațional

Proiectul reprezintă un exercițiu practic de aplicare a programării logice și de dezvoltare a unui sistem de raționament bazat pe reguli.

Acesta demonstrează modul în care o problemă poate fi reprezentată declarativ și rezolvată prin inferență logică, fără implementarea unui algoritm procedural tradițional.

---

# 🇬🇧 English 

## 📌 About the Project

Detectivul Logic is a Prolog-based software project that uses declarative programming, logical inference and backtracking to automatically solve logic puzzles.

The application acts as a small reasoning engine capable of analyzing character behavior, evaluating logical conditions and identifying all possible solutions to a given problem.

## 🎯 Project Objectives

- Apply logic programming concepts.
- Represent knowledge using facts and rules.
- Implement a logical inference mechanism.
- Use backtracking to identify possible solutions.
- Separate data from the solving algorithm.
- Develop a modular and extensible system.
- Verify correctness through automated testing.

## ⚙️ Features

- Representation of weekdays and temporal relationships.
- Dynamic definition of characters and their lying schedules.
- Support for a variable number of characters.
- Automatic evaluation of character behavior.
- Detection of behavioral changes between consecutive days.
- Support for three logical conditions:
  - `toti` – all characters must change their behavior.
  - `cel_putin_unul` – at least one character must change their behavior.
  - `exact_unul` – exactly one character must change their behavior.
- Puzzle configuration validation.
- Identification of all possible solutions.
- Generation of analysis reports for individual days.
- Explanation of character behavior and solution validity.
- Automated testing using PL-Unit.

## 🧠 Initial Problem

The original puzzle involves two characters:

**The Lion**
- Lies on Monday.
- Lies on Tuesday.
- Lies on Wednesday.
- Tells the truth on all remaining days.

**The Unicorn**
- Lies on Thursday.
- Lies on Friday.
- Lies on Saturday.
- Tells the truth on all remaining days.

The objective is to identify the days when both characters change their behavior compared to the previous day.

The selected condition is `toti` (all characters).

**Expected result:**

```prolog
Zile = [joi].
```

## 🏗️ Project Architecture

The project follows a modular architecture, with each source file responsible for a specific part of the application.

```text
detectivul-logic-prolog/
│
├── src/
│   ├── zile.pl
│   ├── reguli.pl
│   └── rezolvitor.pl
│
├── exemple/
│   └── puzzle-uri.pl
│
├── teste/
│   └── teste.pl
│
└── README.md
```

### Module Description

| File | Responsibility |
|---|---|
| `zile.pl` | Defines weekdays and temporal relationships. |
| `reguli.pl` | Evaluates character behavior and behavioral changes. |
| `rezolvitor.pl` | Validates puzzles, evaluates logical conditions and generates solutions. |
| `puzzle-uri.pl` | Contains predefined puzzle examples. |
| `teste.pl` | Contains automated tests. |

## 🛠️ Technologies

- **Prolog** – programming language used to implement the reasoning engine.
- **SWI-Prolog** – execution environment.
- **PL-Unit** – automated testing framework.

### Computer Science Concepts

- Declarative programming.
- Logic programming.
- Knowledge representation.
- Logical facts and rules.
- Logical inference.
- Backtracking.
- Negation as failure.
- Predicates and recursion.
- Modular software architecture.
- Data validation.
- Automated testing.

## 💻 Installation and Setup

### Requirements

- SWI-Prolog installed.
- Git (optional, for cloning the repository).

Download SWI-Prolog:

https://www.swi-prolog.org/

### Clone the Repository

```bash
git clone https://github.com/IonutD3/detectivul-logic-prolog.git
```

Navigate to the project directory:

```bash
cd detectivul-logic-prolog
```

### Load the Modules

Start SWI-Prolog from the project root directory:

```prolog
?- [src/rezolvitor].
?- [exemple/puzzle-uri].
```

## ▶️ Usage Examples

### 1. Solve the Initial Puzzle

```prolog
?- puzzle_uri:puzzle_initial(P),
   rezolvitor:solutii(P, Zile).
```

Expected output:

```prolog
Zile = [joi].
```

### 2. At Least One Character Changes Behavior

```prolog
?- puzzle_uri:puzzle_cel_putin_unul(P),
   rezolvitor:solutii(P, Zile).
```

Expected output:

```prolog
Zile = [luni, joi, duminica].
```

### 3. Exactly One Character Changes Behavior

```prolog
?- puzzle_uri:puzzle_exact_unul(P),
   rezolvitor:solutii(P, Zile).
```

Expected output:

```prolog
Zile = [luni, duminica].
```

### 4. Puzzle with Three Characters

```prolog
?- puzzle_uri:puzzle_trei_personaje(P),
   rezolvitor:solutii(P, Zile).
```

Expected output:

```prolog
Zile = [joi].
```

### 5. Validate a Specific Day

```prolog
?- puzzle_uri:puzzle_initial(P),
   rezolvitor:zi_valida(P, joi).
```

Expected output:

```prolog
true.
```

### 6. Explain a Solution

```prolog
?- puzzle_uri:puzzle_initial(P),
   rezolvitor:explica_zi(P, joi).
```

Example output:

```text
Analysis of the day: joi
Previous day: miercuri

leu: today = adevar, yesterday = minte, change = da

unicorn: today = minte, yesterday = adevar, change = da

Condition: toti
Result: VALID DAY
```

## 🧪 Testing

The project includes automated tests covering the main application features.

The test suite checks:

- Weekday definitions and temporal relationships.
- Character behavior evaluation.
- Puzzle structure validation.
- Logical condition evaluation.
- Correct solution generation.
- Invalid configuration handling.
- Analysis report generation.

### Running Tests

Load the test file:

```prolog
?- [teste/teste].
```

Run the test suite:

```prolog
?- run_tests.
```

## 📚 Educational Purpose

This project is a practical exercise in logic programming and rule-based reasoning system development.

It demonstrates how a problem can be represented declaratively and solved through logical inference rather than traditional procedural algorithms.

---

## 👤 Autor / Author

**IonutD**
