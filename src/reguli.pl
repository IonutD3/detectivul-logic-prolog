% ==========================================
% MODUL: REGULI LOGICE
% Determina comportamentul personajelor.
% ==========================================

:- module(reguli, [
    comportament/3,
    analiza_comportament/4
]).

:- use_module(zile).


% Determina daca personajul minte sau spune adevarul.

comportament(personaj(_, ZileMinciuna), Zi, minte) :-
    zile:zi(Zi),
    memberchk(Zi, ZileMinciuna).

comportament(personaj(_, ZileMinciuna), Zi, adevar) :-
    zile:zi(Zi),
    \+ memberchk(Zi, ZileMinciuna).


% Analizeaza comportamentul personajului
% astazi si ieri.

analiza_comportament(Personaj, Azi, Ieri, Rezultat) :-

    comportament(Personaj, Azi, ComportamentAzi),

    comportament(Personaj, Ieri, ComportamentIeri),

    (
        ComportamentAzi \= ComportamentIeri
        ->
        Schimbare = da
        ;
        Schimbare = nu
    ),

    Personaj = personaj(Nume, _),

    Rezultat = stare(
        Nume,
        ComportamentAzi,
        ComportamentIeri,
        Schimbare
    ).
