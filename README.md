# Daca se poate aplica Jacobi
A * X = B

1. A = L + U + D
2. G = (-1) * D^{-1} * (L + U)
3. lambda_1, lambda_2, lambda_3 -> solutiile sistemului:
    det(I3 * lambda - G) = 0
4. rho(G) < 1 <=> max(abs(lambda_i)) < 1 

# Triangularizare directa / Gauss / factorizare LU
A * X = B

Vrem sa descompunem A in doua matrice L si U
A = L * U

1.
U = A       // Copie al lui A
L = I_n     // Matricea identitate

pentru fiecare coloana k, elementul u_kk devine pivot (cel de pe diagonala principala)
1. Calcularea multiplicator
M_I = u_ik / u_kk              // m_ik = multiplicator
                                // u_ik = elementul pe care vr sa il fac 0
                                // u_kk = pivot

A_i+1 = M_i * A_i

L = M_1^-1 * M_2^-1

3. Modificarea matricei U
Se scade din randul i randul pivotului inmultit cu multiplicatorul
Randul i <- Randul i - m_ik * Randul k

Pe urma, se rezolva
L * Y = B
Y s.n vector intermediar

si

U * x = Y

Limita: daca un pivot devine 0, sau o valoare extrem de mica, algoritmul se blocheaza sau devine instabil
de aceea se foloseste descompunere LU cu pivotare partiala
P * A = L * U

# Newton
x + sin(x) = 1

Verifica existenta solutiei in intervalul [0, 1]
1. definim functia
f(x) = x + sin(x) - 1           // mutam in dreapta totul

ecuatia ramane f(x) = 0

2. calculam la capete

f(0) = -1 < 0
f(1) = sin(1) > 0

f(x) continua (suma de functii continue) -> exista solutiein [0, 1]

Convergenta

derivezi

f'(x) = 1 + cos(x)
f''(x) = ...

tb sa dem ca f'(x) nu trece prin 0 si f"(x) are semn constant

# Polinom lagrange

x       | 1     | 1.5   | 0.5   |     2  |
f(x)    | 0.761 | 0.477 | 0.625 |  0.169 |

l0(x) = (x - x1) / (x0 - x1) * (x - x2) / (x0 - x2) * (x - x3) / (x0 - x3)
la fel pt l1(x) si l2 si l3

sus am x - fiecare, jos x0 - fiecare

L(x) = f(x0)*l0 + f(x1)*l1 + f(x2)*l2 + f(x3)*l3 = ...

# Spline liniara
x       | -1     | 1   |  3
f(x)    |  1     | 3   | 13

Rețetă pentru orice exercițiu cu spline liniar
Unești punctele două câte două cu drepte.
Calculezi panta fiecărei drepte:

mi = (y_{i+1} - y_{i} ) / (x_{i+1} - x_{i})

Scrii ecuația fiecărei drepte.
Pentru derivată într-un punct, iei panta dreptei din intervalul respectiv.
Pentru integrală, integrezi pe fiecare interval separat și aduni.

conditii spline patratic
spline-ul tb sa treaca prin puncte

continuitatea derivatei
s'0(x1) = s'1(x1)

pt cubic, si continuitatea derivatei a 2 a
