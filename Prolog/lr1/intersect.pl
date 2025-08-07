% main predicat nahozhd peresech spiscov
intersect([X1 | Y1], [X2 | Y2]) :-
    X1 =:= X2, % if perv elem spiscov ravni
    write(X1), write(" "), % cout 1
    intersect(Y1, [X2 | Y2]). % recurs intersect

intersect([X1 | Y1], [X2 | Y2]) :-
    X1 =\= X2,% if perv elem spiscov ne ravni
    intersect2(X1, Y1, [X2 | Y2], Y2).
intersect([], [_ | _]) :- % if perv spisoc pust
    !. % otsechenie
intersect2(X, Y1, Y2, [Z | _]) :-
    X =:= Z,
    write(X), write(" "),
    intersect(Y1, Y2).
intersect2(X, Y1, Y2, [Z | T]) :-
    X =\= Z,
    intersect2(X, Y1, Y2, T).
intersect2(_, Y1, Y2, []) :- % if vtorot spisoc pust
    intersect(Y1, Y2).
