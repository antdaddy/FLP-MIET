delta([X|Y]):-
    write(X),
    write(" "),
    delta2(X,Y).
delta2(X,[Y|Z]):-
    Y1 is Y-X,
    write(Y1),
    write(" "),
    delta2(Y,Z).
delta2(_,[ ]):-!.
