% ==========================================
% TESTE AUTOMATE
% DETECTIVUL LOGIC
% ==========================================

:- begin_tests(detectivul_logic).

:- use_module('../src/zile').
:- use_module('../src/reguli').
:- use_module('../src/rezolvitor').
:- use_module('../exemple/puzzle-uri').


% ------------------------------------------
% TESTE PENTRU ZILE
% ------------------------------------------

test(numar_zile) :-

    findall(Z, zile:zi(Z), Zile),

    length(Zile, 7).


test(ieri_luni_este_duminica) :-

    zile:ieri(luni, duminica).


% ------------------------------------------
% TESTE PENTRU COMPORTAMENT
% ------------------------------------------

test(leu_minte_luni) :-

    reguli:comportament(
        personaj(leu, [luni, marti, miercuri]),
        luni,
        minte
    ).


test(leu_spune_adevarul_joi) :-

    reguli:comportament(
        personaj(leu, [luni, marti, miercuri]),
        joi,
        adevar
    ).


% ------------------------------------------
% TESTE PENTRU VALIDAREA PUZZLE-ULUI
% ------------------------------------------

test(puzzle_initial_valid) :-

    puzzle_initial(P),

    rezolvitor:puzzle_valid(P).


test(puzzle_lista_goala, [fail]) :-

    rezolvitor:puzzle_valid(
        puzzle([], toti)
    ).


test(puzzle_conditie_invalida, [fail]) :-

    rezolvitor:puzzle_valid(
        puzzle(
            [personaj(leu, [luni])],
            conditie_inexistenta
        )
    ).


test(puzzle_zi_invalida, [fail]) :-

    rezolvitor:puzzle_valid(
        puzzle(
            [personaj(leu, [ianuarie])],
            toti
        )
    ).


test(puzzle_nume_duplicate, [fail]) :-

    rezolvitor:puzzle_valid(
        puzzle(
            [
                personaj(leu, [luni]),
                personaj(leu, [marti])
            ],
            toti
        )
    ).


% ------------------------------------------
% TESTE PENTRU SOLUTII
% ------------------------------------------

test(solutie_initiala) :-

    puzzle_initial(P),

    rezolvitor:solutii(P, Zile),

    assertion(Zile == [joi]).


test(solutii_cel_putin_unul) :-

    puzzle_cel_putin_unul(P),

    rezolvitor:solutii(P, Zile),

    assertion(
        Zile == [luni, joi, duminica]
    ).


test(solutii_exact_unul) :-

    puzzle_exact_unul(P),

    rezolvitor:solutii(P, Zile),

    assertion(
        Zile == [luni, duminica]
    ).


test(puzzle_trei_personaje) :-

    puzzle_trei_personaje(P),

    rezolvitor:solutii(P, Zile),

    assertion(Zile == [joi]).


% ------------------------------------------
% TESTE PENTRU EXPLICATII
% ------------------------------------------

test(raport_joi) :-

    puzzle_initial(P),

    rezolvitor:raport_zi(
        P,
        joi,
        raport(
            joi,
            miercuri,
            Stari,
            toti,
            da
        )
    ),

    length(Stari, 2).


test(raport_luni_invalid) :-

    puzzle_initial(P),

    rezolvitor:raport_zi(
        P,
        luni,
        raport(
            luni,
            duminica,
            _,
            toti,
            nu
        )
    ).


:- end_tests(detectivul_logic).