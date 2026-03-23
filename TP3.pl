:- dynamic(regle/2).
:- dynamic(fait/1).

regle([p],q).
regle([l,m],p).
regle([b,l],m).
regle([a,p],l).
regle([a,b],l).

%supprimer_faits_existants
supprimer_fais_existants :-
	retract(fait(_)),!,
	supprimer_faits_existants.

%ajouter_faits(+L).
ajouter_faits([X]) :-asserta(fait(X)),!.
ajouter_faits([H|T]) :-asserta(fait(H)),ajouter_faits(T).

%initier_base_faits(+L).
initier_base_faits(L) :- supprimer_faits_existants, ajouter_faits(L).

%liste_faits(+L).
liste_faits([X]):-fait(X),!.
liste_faits([H|T]):-fait(H),liste_faits(T).

%nouveau_fait_derivable(?L).
nouveau_fait_derivable(X):- regle(L,X), \+(fait(X)), liste_faits(L).

%chainage_avant_sat.
chainage_avant_sat:-nouveau_fait_derivable(X),!,
		    asserta(fait(X)),
		    write('nouveau fait : '), write(X), write('\n'),
		    chainage_avant_sat.
chainage_avant_sat.

%preuve_av_sat(+L,+B).
preuve_av_sat(L,B):-initier_base_faits(L), chainage_avant_sat,(fait(B) -> write(B), write(' est prouvable.\n'); write(B), write(' n\'est pas prouvable.\n')).

%prouver_liste(+ListeButs,+L)
prouver_liste([], _).
prouver_liste([H|T], L) :- chainage_arriere(H, L), prouver_liste(T, L).
 
%chainage_arriere(+B, +L)
chainage_arriere(B, _) :- fait(B), !.
chainage_arriere(B, L) :- regle(P, B), \+(membre(B, L)), prouver_liste(P, [B|L]).

%membre(+X, +L)
membre(X, [X|_]).
membre(X, [_|T]) :- membre(X, T).

%preuve_ar(+L, +B)
preuve_ar(L, B) :- initier_base_faits(L), (chainage_arriere(B, []) -> 
       write(B), write(' est prouvable'), write('\n');  
       write(B), write(' n\'est pas prouvable'), write('\n')
    ).

