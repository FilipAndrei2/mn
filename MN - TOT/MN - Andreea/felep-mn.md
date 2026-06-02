# Jacobi

ai sistemul
A * x = b

si un vector initial x^(0)

Pas 1:

verifici daca toate elementele de pe diagonala sunt nenule
daca exista zero pe diagonala -> trebuie permutate liniile

Se separa matricea
A = L + D + U

formula de iteratie
x^(k+1) = D^-1 * (b - (L+U)*x^(k))
