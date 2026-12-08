% ==========================================
% MODUL: ZILE
% Zilele saptamanii si relatia temporala.
% ==========================================

:- module(zile, [
    zi/1,
    ieri/2
]).

zi(luni).
zi(marti).
zi(miercuri).
zi(joi).
zi(vineri).
zi(sambata).
zi(duminica).

ieri(luni, duminica).
ieri(marti, luni).
ieri(miercuri, marti).
ieri(joi, miercuri).
ieri(vineri, joi).
ieri(sambata, vineri).
ieri(duminica, sambata).
