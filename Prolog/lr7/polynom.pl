% main
polynom(Expr) :-
    write('Start '), write(Expr), nl,
    expr_to_terms(Expr, Terms),
    write('Slagaemie: '), write(Terms), nl,
    check_non_zero_coefficients(Terms),
    check_decreasing_degrees(Terms),
    write('Mnogochlen v normal form.'), nl.

% koef, stepen
expr_to_terms(Expr, Terms) :-
    split_terms(Expr, RawTerms),
    normalize_terms(RawTerms, Terms).

% split
split_terms(A + B, Terms) :-
    !,
    split_terms(A, TermsA),
    split_terms(B, TermsB),
    append(TermsA, TermsB, Terms).
split_terms(Coeff * x^Power, [(Coeff, Power)]) :- !.
split_terms(x^Power, [(1, Power)]) :- !.
split_terms(Coeff * x, [(Coeff, 1)]) :- !.
split_terms(x, [(1, 1)]) :- !.
split_terms(Coeff, [(Coeff, 0)]) :- number(Coeff), !.

% sort
normalize_terms(Terms, Sorted) :-
    predsort(compare_degree, Terms, Sorted).

% sort
compare_degree(>, (_, P1), (_, P2)) :- P1 < P2.
compare_degree(<, (_, P1), (_, P2)) :- P1 > P2.

% zero koef
check_non_zero_coefficients([]).
check_non_zero_coefficients([(Coeff, _) | Rest]) :-
    Coeff \= 0,
    check_non_zero_coefficients(Rest).

% stepen down
check_decreasing_degrees([_]).
check_decreasing_degrees([(_, P1), (_, P2) | Rest]) :-
    P1 > P2,
    check_decreasing_degrees([(_, P2) | Rest]).
