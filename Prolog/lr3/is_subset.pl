is_subset([], _).
is_subset([H|T], Set2) :-
    member_set(H, Set2),
    is_subset(T, Set2).
