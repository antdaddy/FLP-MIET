%main predic vyzivaet encode2
rleEncode([X|Y]) :-
    rle_encode2(X, Y).

rle_encode2(X, []) :-
    write(X), write(" ").

rle_encode2(X, [Y|Z]) :-
    X \== Y, %sravnenie arifm
    write(X), write(" "),
    rle_encode2(Y, Z).

rle_encode2(X, [Y|Z]) :-
    X == Y, % sravn termov
    N is 2,
    rle_encode3(X, N, Z).

rle_encode3(X, N, []) :-
    write("{"),
    write(X), write(","), write(N),
    write("} ").

rle_encode3(X, N, [Y|Z]) :-
    X \== Y,
    write("{"),
    write(X), write(","), write(N),
    write("} "),
    rle_encode2(Y, Z).

rle_encode3(X, N, [Y|Z]) :-
    X == Y,
    N1 is N + 1,
    rle_encode3(X, N1, Z).
