set_union([], List2, List2).
set_union([H|T], List2, Result) :-
    member(H, List2),
    set_union(T, List2, Result).

set_union([H|T], List2, [H|Result]) :-
    \+ member(H, List2),
    set_union(T, List2, Result).

%set_union([], List2, List2).
%set_union(List1, [], List1) :-
  %  List1 \= []. % чтобы избежать дублирования ответов
