function [rez, is_schur] = sub3_nr4_f(matr, n)
% Voda Georgian
% 1108A

%%% Aplciare test decuplare

EPS = input('EPS = ');
matr_d = matr';
for k = 1 : n
    if(matr_d(k + 1, k) < EPS * (abs(matr_d(k, k)) + abs(matr_d(k+1, k+1))))
       matr_d(k + 1, k) = 0; 
    end
end

%%% Verificam daca elementele de sub subiagonala principala sunt 0;
%%% adica daca este in forma superior Hassenberg
flag = 0;
for i = 3 : n
    for j = 1 : i - 2
        if(matr(i, j) ~= 0)
            flag = 1;
        end
    end
end

if(flag == 1)
    rez = 0;
    fprintf("Matricea nu este in forma suerior Hassenberg!");
    return
end

%%% Verificam elementele de sub diagonala principala (daca este in forma
%%% canonica Schur)
is_schur = 1;

for i = 2 : n
    for j = 1 : i - 1
        if(matr_d(i, j) ~= 0)
            is_schur = 0;
        end
    end
end

rez = matr_d';
end

