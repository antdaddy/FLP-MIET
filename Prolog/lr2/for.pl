for(Init, Cond, Step, Body) :-
    call(Cond, Init),!,
    call(Body, Init),
    call(Step, Init, Next),
    for(Next, Cond, Step, Body).
for(_,_,_,_):-!.

% while x < 5
less_than_5(X) :- X < 5.

% x=x+1
increment(X, Next):-Next is X + 1.

% cout x
print_value(X):-writeln(X).
