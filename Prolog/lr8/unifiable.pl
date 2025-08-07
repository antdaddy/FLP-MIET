unifiable([], _, []).
unifiable([H|T], Term, [H|Result]) :-
    copy_term(Term, TermCopy),  % copy Term
    copy_term(H, HCopy),       % copy elem
    catch(HCopy = TermCopy, _, fail),
    !,
    unifiable(T, Term, Result).
unifiable([_|T], Term, Result) :-
    unifiable(T, Term, Result).
