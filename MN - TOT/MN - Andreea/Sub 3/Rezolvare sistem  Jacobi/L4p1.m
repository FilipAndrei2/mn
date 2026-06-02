EPS = input('EPS = ');
max_iter = input('max_iter = ');
n = 1;
reluare_5 = 1;
reluare_2 = 1;

while(reluare_2 || reluare_5)
    if(reluare_2)
        %%% citire numar elemente
        while(n < 2)
           fprintf('!!! Dimensiunea matricii trebuie sa fie cel putin 2!\n');
           n = input('n = ');
        end

        %%% citire matrice a
        a = zeros(n);
        for i = 1:n
            fprintf('Linia %g = ', i);
            a(i, :) = input('');
        end

        %%% verificare diagonala principala
        i = 1;
        while(i <= n)
           if(abs(a(i, i) < EPS))
               fprintf('Element de pe diagonla principala nul sau foarte mic!\n');
               fprintf('Reintroduceti matricea a:\n');
               for j = 1:n
                    fprintf('Linia %g = ', j);
                    a(j, :) = input('');
               end
               i = 1;
           else
               i = i + 1;
           end
        end

        %%% citire vector b
        b = zeros(n, 1);
        fprintf('Citire elemente vector b:\n');
        for i = 1:n
            fprintf('Linia %g = ', i);
            b(i, 1) = input('');
        end
    end

    %%% citire vector xn
    if(reluare_5 || reluare_2)
        xn = zeros(n, 1);
        fprintf('Citire elemente vector xn:\n');
        for i = 1:n
            fprintf('Linia %g = ', i);
            xn(i, 1) = input('');
        end
        reluare_5 = 0;
    end

    %%% studiul de convergenta
    nn = diag(diag(a));
    p = nn - a;
    g = inv(nn) * p;
    valp = eig(g);
    ro = max(abs(valp));
    fprintf('Raza spectrala matrice conergenta, ro = %g\n', ro);
    if(ro < 1)
        fprintf('\nMetoda converge!\n');
    else
        fprintf('\nMetoda NU converge!!!!\n');
    end

    %%% Metoda JACOBI
    vninf = 1;
    iter = 0;
    format long e;
    while ((vninf > EPS) && (iter < max_iter))
        iter = iter + 1;
        xv = zeros(n, 1);
        xv = xn;
        for i = 1:n
           sum = 0;
           for j = 1:i - 1
               sum = sum + a(i, j) * xv(j);
           end
           for j = i + 1:n
               sum = sum + a(i, j) * xv(j);
           end
           xn(i) = (b(i) - sum) / a(i, i);
        end
        vninf = max(abs(xn - xv));
        fprintf('iter = %g\n', iter);
        xn
        vninf
    end

    x = a \ b; %%% Calcul solutie folosind facilitatile Matlab
    format short;
    iter
    xn
    x

    reluare_2 = 0;
    reluare_5 = 0;
    reluare_2 = input('Reluati tot programul? 1 = Da | 0 = Nu\n');
    reluare_5 = input('Reluati programul cu alta estimare? 1 = Da | 0 = Nu\n');

end
