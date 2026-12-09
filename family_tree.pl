% Family Tree Program in Prolog

% 1. Male facts
male(john).
male(david).
male(robert).
male(ben).
male(daniel).
male(mark).

% 2. Female facts
female(linda).
female(mary).
female(susan).
female(alice).
female(carol).
female(emma).

% 3. Parent facts
parent(john, mary).
parent(john, robert).
parent(linda, mary).
parent(linda, robert).
parent(mary, alice).
parent(mary, ben).
parent(david, alice).
parent(david, ben).
parent(robert, carol).
parent(robert, daniel).
parent(susan, carol).
parent(susan, daniel).
parent(alice, emma).
parent(mark, emma).

% 4. Child relationship
child(X, Y) :-
    parent(Y, X).

% 5. Father relationship
father(X, Y) :-
    male(X),
    parent(X, Y).

% 6. Mother relationship
mother(X, Y) :-
    female(X),
    parent(X, Y).

% 7. Recursive ancestor depth
ancestor_depth(X, Y, 1) :-
    parent(X, Y).

ancestor_depth(X, Y, N) :-
    N > 1,
    M is N - 1,
    parent(X, Z),
    ancestor_depth(Z, Y, M).

% 8. Grandparent relationship using recursion
grandparent(X, Y) :-
    ancestor_depth(X, Y, 2).

% 9. Sibling relationship
sibling(X, Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.

% 10. Cousin relationship
cousin(X, Y) :-
    parent(P1, X),
    parent(P2, Y),
    sibling(P1, P2),
    X \= Y.

% 11. Recursive ancestor relationship
ancestor(X, Y) :-
    parent(X, Y).

ancestor(X, Y) :-
    parent(X, Z),
    ancestor(Z, Y).

% 12. Descendant relationship
descendant(X, Y) :-
    ancestor(Y, X).

% 13. Find all children
children(X, List) :-
    findall(Y, parent(X, Y), Results),
    sort(Results, List).

% 14. Find all siblings
siblings(X, List) :-
    findall(Y, sibling(X, Y), Results),
    sort(Results, List).

% 15. Find all cousins
cousins(X, List) :-
    findall(Y, cousin(X, Y), Results),
    sort(Results, List).

% 16. Find all descendants
all_descendants(X, List) :-
    findall(Y, descendant(Y, X), Results),
    sort(Results, List).

% 17. Find all grandchildren
grandchildren(X, List) :-
    findall(Y, grandparent(X, Y), Results),
    sort(Results, List).

% End of Program
