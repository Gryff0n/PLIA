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

femme(augustine).
femme(becassine).
femme(chantal).
femme(daniela).
femme(celestine).
femme(brigitte).
femme(charlotte).
femme(caroline).

enfant(bernard, andre).
enfant(bernard, augustine).
enfant(clement, bernard).
enfant(clement, becassine).
enfant(dudulle, clement).
enfant(dudulle, chantal).
enfant(damien, clement).
enfant(damien, chantal).
enfant(daniela, clement).
enfant(daniela, chantal).
enfant(celestine, bernard).
enfant(celestine, becassine).
enfant(brigitte, andre).
enfant(brigitte, augustine).
enfant(cedric, brigitte).
enfant(cedric, baptiste).
enfant(caroline, brigitte).
enfant(caroline, baptiste).
enfant(didier, cedric).
enfant(didier, charlotte).
enfant(dagobert, cedric).
enfant(dagobert, charlotte).
enfant(dominique, cedric).
enfant(dominique, charlotte).
enfant(babar, andre).
enfant(babar, augustine).

parent(Y,X) :- enfant(X,Y).
fils(X,Y) :- enfant(X,Y), homme(X).
fille(X,Y) :- enfant(X,Y), femme(X).
pere(X,Y) :- enfant(Y,X), homme(X).
mere(X,Y) :- enfant(Y,X), femme(X).
grand_parent(X,Z) :- parent(X,Y), parent(Y,Z).
grand_pere(X,Z) :- parent(X,Y), parent(Y,Z), homme(X).
grand_mere(X,Z) :- parent(X,Y), parent(Y,Z), femme(X).
petit_fils(X,Y) :- grand_parent(Y,X), homme(X).
petit_fille(X,Y) :- grand_parent(Y,X), femme(X).
frere_ou_soeur(X,Y) :- pere(A,X), mere(B,X), pere(A,Y), mere(B,Y), X\=Y.
frere(X,Y) :- frere_ou_soeur(X,Y), homme(X).
soeur(X,Y) :- frere_ou_soeur(X,Y), femme(X).
oncle_ou_tante(X,Y) :- parent(Z,Y), frere_ou_soeur(X,Z).
oncle(X,Y) :- oncle_ou_tante(X,Y), homme(X).
tante(X,Y) :- oncle_ou_tante(X,Y), femme(X).
cousin_ou_cousine(X,Y) :- enfant(X,Z), oncle_ou_tante(Z,Y).
cousin(X,Y) :- cousin_ou_cousine(X,Y), homme(X).
cousine(X,Y) :- cousin_ou_cousine(X,Y), femme(X).
ancetre(X,Y) :- parent(X,Y).
ancetre(X,Y) :- parent(Z,Y), ancetre(X,Z).
descendant(X,Y) :- ancetre(Y,X).

/* 5.  ?- homme(andre).

yes
| ?- femme(andre).

no
| ?- enfant(bernard, caroline).

no

| ?- enfant(caroline, brigitte), femme(caroline).

true ? 

yes

| ?- enfant(caroline, X), homme(X).              

X = baptiste

yes
| ?- enfant(X, bernard).

X = clement ? ;

X = celestine ? 
| ?- enfant(bernard, X), enfant(brigitte, X).

X = andre ? ;

X = augustine

yes
| ?- enfant(bernard, X), enfant(brigitte, X), femme(X).

X = augustine

yes

| ?- enfant(Y,X).

X = andre
Y = bernard ? ;

X = augustine
Y = bernard ? ;

X = bernard
Y = clement ? ;

X = becassine
Y = clement ? ;

X = clement
Y = dudulle ? ;

X = chantal
Y = dudulle ? ;

X = clement
Y = damien ? ;

X = chantal
Y = damien ? ;

X = clement
Y = daniela ? ;

X = chantal
Y = daniela ? ;

X = bernard
Y = celestine ? ;

X = becassine
Y = celestine ? ;

X = andre
Y = brigitte ? ;

X = augustine
Y = brigitte ? ;

X = brigitte
Y = cedric ? ;

X = baptiste
Y = cedric ? ;

X = brigitte
Y = caroline ? ;

X = baptiste
Y = caroline ? ;

X = cedric
Y = didier ? ;

X = charlotte
Y = didier ? ;

X = cedric
Y = dagobert ? ;

X = charlotte
Y = dagobert ? ;

X = cedric
Y = dominique ? ;

X = charlotte
Y = dominique ? ;

X = andre
Y = babar ? ;

X = augustine
Y = babar

| ?- homme(X), femme(Y), enfant(Z,X), enfant(Z,Y).

X = andre
Y = augustine
Z = bernard ? ;

X = andre
Y = augustine
Z = brigitte ? ;

X = andre
Y = augustine
Z = babar ? 

| ?- enfant(caroline, X), enfant(caroline, Y), enfant(celestine, X), enfant(celestine, Y), homme(X), femme(Y). 

no

*/
