dad(alex, liza). % отец = dad
dad(alex, fedor).
mom(ann, liza).  % мать = mom
mom(ann, fedor).
mom(liza, den).

parent(X, Y) :- dad(X, Y). % родитель = parent
parent(X, Y) :- mom(X, Y).

% Предок_потомок = ancestor_descendant
ancestor_descendant(X, Y) :- parent(X, Y).
ancestor_descendant(X, Y) :-
    parent(X, Z),
    ancestor_descendant(Z, Y).


% список = list
list([1, 2, 3, 4]).
list([red, blue, orange, green]).
list([x, y, z, a]).

my_last(List, Last) :-
    list(List),
    last(List, Last).
last([X], X).
last([_ | T], X) :-
    last(T, X).

% tests
test_ancestor :-
    ancestor_descendant(alex, liza),       % Алекс - предок Лизы
    ancestor_descendant(ann, den),         % Анна - предок Дена
    \+ ancestor_descendant(liza, ann).     % Лиза НЕ предок Анны
test_last :-
    my_last([1,2,3,4], 4),
    my_last([x,y,z,a], a),
    \+ my_last([red,blue], green).

test :-
    test_ancestor,
    test_last,
    write('Tests are true!').
