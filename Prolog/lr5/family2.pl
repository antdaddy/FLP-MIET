parent(anna, masha).    % Анна - мать Маши
parent(mark, anna).     % Марк - отец Анны
parent(mark, lisa).     % Марк - отец Лизы (анна и лиза - сестры)

female(anna).
female(masha).
female(lisa).
male(mark).
sister(X, Y) :-
    parent(Z, X),
    parent(Z, Y),
    female(X),
    X \= Y.
aunt(X, Y) :-
    sister(X, Z),
    parent(Z, Y),
    female(X).
