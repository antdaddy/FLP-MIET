antimap([ ],_,[ ]):-
    !.
antimap([Pred1|Pred2],X,[Res1|Res2]):-
    call(Pred1,X,Res1),
    antimap(Pred2,X,Res2).
fun3_1(X,Res):-
    Res is X+2.
fun3_2(X,Res):-
    Res is X*3.
