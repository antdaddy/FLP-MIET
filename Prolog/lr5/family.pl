father(john, mary).
father(john, peter).
mother(anna, mary).

happy(X) :- father(X, _).
happy(X) :- mother(X, _).
