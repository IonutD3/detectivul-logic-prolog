% ==========================================
% EXEMPLE DE PUZZLE-URI
% ==========================================

:- module(puzzle_uri, [
    puzzle_initial/1,
    puzzle_cel_putin_unul/1,
    puzzle_exact_unul/1,
    puzzle_trei_personaje/1
]).


% Puzzle-ul initial: leu si unicorn.

puzzle_initial(
    puzzle(
        [
            personaj(leu, [luni, marti, miercuri]),
            personaj(unicorn, [joi, vineri, sambata])
        ],
        toti
    )
).


% Cel putin un personaj isi schimba comportamentul.

puzzle_cel_putin_unul(
    puzzle(
        [
            personaj(leu, [luni, marti, miercuri]),
            personaj(unicorn, [joi, vineri, sambata])
        ],
        cel_putin_unul
    )
).


% Exact un personaj isi schimba comportamentul.

puzzle_exact_unul(
    puzzle(
        [
            personaj(leu, [luni, marti, miercuri]),
            personaj(unicorn, [joi, vineri, sambata])
        ],
        exact_unul
    )
).


% Puzzle cu trei personaje.

puzzle_trei_personaje(
    puzzle(
        [
            personaj(leu, [luni, marti, miercuri]),
            personaj(unicorn, [joi, vineri, sambata]),
            personaj(urs, [marti, miercuri])
        ],
        toti
    )
).
