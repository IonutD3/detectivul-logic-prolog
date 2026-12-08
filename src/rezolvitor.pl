% ==========================================
% MODUL: REZOLVITOR
% Motor generalizat de rezolvare logica.
% ==========================================

:- module(rezolvitor, [
    puzzle_valid/1,
    zi_valida/2,
    solutii/2,
    raport_zi/3,
    explica_zi/2,
    afiseaza_solutii/1
]).

:- use_module(zile).
:- use_module(reguli).


% ------------------------------------------
% 1. VALIDAREA PUZZLE-ULUI
% ------------------------------------------

puzzle_valid(puzzle(Personaje, Conditie)) :-

    is_list(Personaje),
    Personaje \= [],

    maplist(personaj_valid, Personaje),

    nume_unice(Personaje),

    memberchk(
        Conditie,
        [toti, cel_putin_unul, exact_unul]
    ).


% Verifica structura unui personaj.

personaj_valid(personaj(Nume, ZileMinciuna)) :-

    atom(Nume),

    is_list(ZileMinciuna),

    maplist(zile:zi, ZileMinciuna),

    sort(ZileMinciuna, ZileUnice),

    length(ZileMinciuna, N),
    length(ZileUnice, N).


% Verifica daca numele personajelor sunt unice.

nume_unice(Personaje) :-

    findall(
        Nume,
        member(personaj(Nume, _), Personaje),
        NumeLista
    ),

    sort(NumeLista, NumeUnice),

    length(NumeLista, N),
    length(NumeUnice, N).


% ------------------------------------------
% 2. ANALIZA PERSONAJELOR
% ------------------------------------------

analizeaza(Azi, Ieri, Personaj, Rezultat) :-

    reguli:analiza_comportament(
        Personaj,
        Azi,
        Ieri,
        Rezultat
    ).


% ------------------------------------------
% 3. VERIFICAREA CONDITIILOR
% ------------------------------------------

% Numarul personajelor care isi schimba
% comportamentul.

numara_schimbari(Stari, Numar) :-

    findall(
        Nume,
        member(stare(Nume, _, _, da), Stari),
        PersonajeSchimbate
    ),

    length(PersonajeSchimbate, Numar).


% Toate personajele trebuie sa isi schimbe comportamentul.

conditie_valida(toti, Total, Schimbari) :-

    Total =:= Schimbari.


% Cel putin un personaj trebuie sa isi schimbe comportamentul.

conditie_valida(cel_putin_unul, _, Schimbari) :-

    Schimbari >= 1.


% Exact un personaj trebuie sa isi schimbe comportamentul.

conditie_valida(exact_unul, _, Schimbari) :-

    Schimbari =:= 1.


% ------------------------------------------
% 4. GENERAREA RAPORTULUI
% ------------------------------------------

raport_zi(
    Puzzle,
    Azi,
    raport(Azi, Ieri, Stari, Conditie, Rezultat)
) :-

    puzzle_valid(Puzzle),

    Puzzle = puzzle(Personaje, Conditie),

    zile:ieri(Azi, Ieri),

    maplist(
        analizeaza(Azi, Ieri),
        Personaje,
        Stari
    ),

    length(Personaje, Total),

    numara_schimbari(Stari, Schimbari),

    (
        conditie_valida(
            Conditie,
            Total,
            Schimbari
        )
        ->
        Rezultat = da
        ;
        Rezultat = nu
    ).


% ------------------------------------------
% 5. VERIFICAREA UNEI ZILE
% ------------------------------------------

zi_valida(Puzzle, Azi) :-

    raport_zi(
        Puzzle,
        Azi,
        raport(_, _, _, _, da)
    ).


% ------------------------------------------
% 6. IDENTIFICAREA SOLUTIILOR
% ------------------------------------------

solutii(Puzzle, Zile) :-

    puzzle_valid(Puzzle),

    findall(
        Zi,
        zi_valida(Puzzle, Zi),
        Zile
    ).


% ------------------------------------------
% 7. EXPLICAREA UNEI ZILE
% ------------------------------------------

explica_zi(Puzzle, Azi) :-

    raport_zi(Puzzle, Azi, Raport),

    Raport = raport(
        Azi,
        Ieri,
        Stari,
        Conditie,
        Rezultat
    ),

    nl,

    format('Analiza zilei: ~w~n', [Azi]),

    format('Ziua precedenta: ~w~n', [Ieri]),

    writeln('------------------------------'),

    maplist(afiseaza_stare, Stari),

    writeln('------------------------------'),

    format('Conditie: ~w~n', [Conditie]),

    (
        Rezultat = da
        ->
        writeln('Rezultat: ZI VALIDA')
        ;
        writeln('Rezultat: ZI INVALIDA')
    ),

    nl.


afiseaza_stare(
    stare(Nume, Azi, Ieri, Schimbare)
) :-

    format(
        '~w: azi = ~w, ieri = ~w, schimbare = ~w~n',
        [Nume, Azi, Ieri, Schimbare]
    ).


% ------------------------------------------
% 8. AFISAREA SOLUTIILOR
% ------------------------------------------

afiseaza_solutii(Puzzle) :-

    solutii(Puzzle, Zile),

    (
        Zile = []
        ->
        writeln('Nu exista solutii pentru acest puzzle.')
        ;
        format('Zilele valide sunt: ~w~n', [Zile])
    ).
