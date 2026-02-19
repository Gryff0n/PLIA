
/* définition des faits */

% les hommes
homme(andre).
homme(bernard).
homme(clement).
homme(dudulle).
homme(damien).
homme(baptiste).
homme(cedric).
homme(didier).
homme(dagobert).
homme(dominique).
homme(babar).

% les femmes
femme(augustine).
femme(becassine).
femme(chantal).
femme(daniela).
femme(celestine).
femme(brigitte).
femme(charlotte).
femme(caroline).

% les enfants
enfant(bernard, andre).
enfant(bernard, augustine).
enfant(brigitte, andre).
enfant(brigitte, augustine).
enfant(babar, andre).
enfant(babar, augustine).
enfant(clement, bernard).
enfant(clement, becassine).
enfant(celestine, bernard).
enfant(celestine, becassine).
enfant(cedric, brigitte).
enfant(cedric, baptiste).
enfant(caroline, brigitte).
enfant(caroline, baptiste).
enfant(dudulle, clement).
enfant(dudulle, chantal).
enfant(damien, clement).
enfant(damien, chantal).
enfant(daniela, clement).
enfant(daniela, chantal).
enfant(didier, cedric).
enfant(didier, charlotte).
enfant(dagobert, cedric).
enfant(dagobert, charlotte).
enfant(dominique, cedric).
enfant(dominique, charlotte).

% les règles

parent(X,Y) :- enfant(Y,X).

% signification en logique
% \pourtout F, \pourtout P [ enfant(F,P) \et homme(F) -> fils(F, P) ]

% en règle de Prolog
fils(Fils, Parent) :-
    enfant(Fils, Parent),
    homme(Fils).

fille(F, P) :-
    enfant(F, P),
    femme(F).

pere(P, E) :-
    parent(P, E),
    homme(P).

mere(M,E) :-
    parent(M, E),
    femme(M).

grand_parent(G_parent, P_enfant) :-
    parent(G_parent, Parent),
    parent(Parent, P_enfant).

% ou bien
% grand_parent(Grandparent,Petitenfant) :-
%    enfant(X,Grandparent), enfant(Petitenfant,X).

petit_enfant(P_enfant, G_parent) :-
    grand_parent(G_parent, P_enfant).

grand_pere(Grandparent,Petitenfant) :-
    grand_parent(Grandparent,Petitenfant),
    homme(Grandparent).

grand_mere(G_mere, P_enfant) :-
    femme(G_mere),
    grand_parent(G_mere, P_enfant).

petit_fils(P_fils, G_parent) :-
    homme(P_fils),
    petit_enfant(P_fils, G_parent).

petite_fille(P_fille, G_parent) :-
    femme(P_fille),
    petit_enfant(P_fille, G_parent).

frere_ou_soeur(Sibling1, Sibling2) :-
    pere(P,Sibling1),
    pere(P,Sibling2),
    mere(M,Sibling1),
    mere(M,Sibling2),
    Sibling1 \= Sibling2. % différent entre deux termes

frere(Frere, Sibling) :-
    homme(Frere),
    frere_ou_soeur(Frere, Sibling).

soeur(Soeur, Sibling) :-
    femme(Soeur),
    frere_ou_soeur(Soeur, Sibling).

oncle_ou_tante(X, Neveu) :-
    frere_ou_soeur(X, Parent),
    enfant(Neveu, Parent).

cousin_ou_cousine(X,Y) :-
    oncle_ou_tante(Z,X),
    enfant(Y,Z).

cousin(X,Y) :-
    cousin_ou_cousine(X,Y),
    homme(X).

cousine(X,Y) :-
    cousin_ou_cousine(X,Y),
    femme(X).

ancetre(A, D) :-
    parent(A, D).
ancetre(A, D) :-
    parent(P, D),
    ancetre(A, P).

descendant(X,Y) :-
    ancetre(Y,X).



analyse([qui, est | L]) :- etat3(L).

etat3([le | L]):- etat4(L).
etat3([la | L]):- etat10(L).
etat3([l | L]):- etat5(L).

etat4([X|L]):- member(X,[pere,frere,grand-pere,oncle, cousin]), etat6(L).

etat5([ancetre | L]) :- etat6(L).
etat5([oncle | L]) :- etat6(L).

etat10([mere | L]) :- etat6(L).
etat10([soeur | L]) :- etat6(L).
etat10([cousine | L]) :- etat6(L).
etat10([tante | L]) :- etat6(L).
etat10([grand-mere | L]) :- etat6(L).

etat6([du | L]) :- etat4(L).
etat6([de | L]) :- etat8(L).
etat6([d  | L]) :- etat7(L).
etat6([]).

etat7([N]) :- member(N,[augustine,andre]).
etat8([la | L]) :- etat10(L).
etat8([N]) :- member(N,[bernard,clement, dudulle, damien, baptiste, cedric, didier, dagobert, dominique, babar, becassine, chantal, daniela, celestine, brigitte, charlotte, caroline]).

motVide(X) :- member(X, [qui, est, le, la, l, de, du, d]).

nettoie([], []).
nettoie([H | T], R) :- motVide(H), nettoie(T, R).
nettoie([H | T], [H | R]) :- nettoie(T, R).

reponse1([Predicat, Individu], X) :- T =.. [Predicat, X, Individu], call(T).


reponse([Predicat, Individu], X) :- T =.. [Predicat, X, Individu], call(T).
reponse([Predicat | Reste], X) :- reponse(Reste, Y), T =.. [Predicat, X, Y], call(T).

question(L, X) :- analyse(L), nettoie(L, LN), reponse(LN, X).

question(L) :-analyse(L),nettoie(L, LN),reponse(LN, X),affiche_question(L),write(' est '), write(X).

affiche_question([qui, est | L]) :- affiche(L).

affiche([]).
affiche([H]) :- write(H).
affiche([H | T]) :-write(H),write(' '),affiche(T).
