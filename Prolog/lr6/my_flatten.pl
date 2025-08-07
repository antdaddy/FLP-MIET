my_flatten([], []).

my_flatten([H | T], Flattened) :-
    my_flatten(H, FlatHead),   % head
    my_flatten(T, FlatTail),   % tail
    append(FlatHead, FlatTail, Flattened). %union

my_flatten(X, [X]) :-
    X \= [],
    X \= [_|_].

:- begin_tests(my_flatten).

% default list
test(flatten_simple) :-
    my_flatten([a, b, c], X),
    X == [a, b, c].

% vlozhennyi
test(flatten_nested) :-
    my_flatten([a, [[b], c], [[d]]], X),
    X == [a, b, c, d].

% gluboko vlozh
test(flatten_deeply_nested) :-
    my_flatten([[1, [2, [3, [4, 5]]]], 6], X),
    X == [1, 2, 3, 4, 5, 6].

% zero list
test(flatten_empty_list) :-
    my_flatten([], X),
    X == [].

:- end_tests(my_flatten).
