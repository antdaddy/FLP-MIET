int_to_binary(0):-!.
%polozhit
int_to_binary(X) :-
    X >= 0,
    X1 is X mod 2,
    X2 is X div 2,
    int_to_binary(X2),
    write(X1).
%otricat
int_to_binary(X) :-
    X < 0,
    write("-"),
    X1 is X * (-1),
    int_to_binary(X1).
