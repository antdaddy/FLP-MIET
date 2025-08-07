split(empty, _, empty, empty) :- !.
% if value<x,Uzel levoe derevo, pravoe podderev split recurs
split(node(Value, Left, Right), X, node(Value, Left, LT), GT) :-
    Value < X,
    split(Right, X, LT, GT).
% if value>x,uzel pravie derevo, lev podder split recurs
split(node(Value, Left, Right), X, LT, node(Value, GT, Right)) :-
    Value > X,
    split(Left, X, LT, GT).
% if = X, split  Left/Right split
split(node(X, Left, Right), X, LT, GT) :-
    split(Left, X, LT, GTLeft),
    split(Right, X, GTRight, GT),
    merge(GTLeft, GTRight, GT).
% merge func
merge(empty, GT, GT).
merge(node(Value, Left, Right), GT, node(Value, Left, NewGT)) :-
    merge(Right, GT, NewGT).
