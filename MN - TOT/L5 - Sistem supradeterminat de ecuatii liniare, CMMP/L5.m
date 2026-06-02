%initializare 
status = 1;
while(status == 1)

n = input('Marimea sistemului n=');

EPS = 1.e-10;
I = eye(n);

%Citire sistem 
fprintf('Va rog introduceti coeficienti sistemului\n')
a_real = I ;
a_im = I;

%Backup

a_real = SISTEMSOLVER(n);
a_im = SISTEMSOLVER(n);

status = input(' 0 - stop , 1 - continue ');
end

%aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
function x = SISTEMSOLVER(n)

    EPS = 1.e-10;
    I = eye(n);
    L = I;
    fprintf('Va rog introduceti coeficienti sistemului\n')
    a = matCitire(n);
    fprintf('Va rog introduceti coeficienti liberi ai sistemului:\n')
    b = zeros(n,1);
    b(:,1) = input(' ');

    %Backup
    bb =b;
    aa = a;

    for k = 1 :n-1
            [m1, ik] = max ( abs ( a(k:n , k) ) ) ;
            ik = ik + (k-1);
            if(ik ~= k)
               wmx = a(k ,:);
               a(k,:) = a(ik,:);
               a(ik,:) =  wmx;
               t =  b(k);
               b(k) = b(ik);
               b(ik) = t;
            end

                %Triangularizare

            if( abs (a(k,k)) > EPS)
               a(k+1:n, k) =  a(k+1:n, k) / a(k, k)  ;
               a(k+1:n,k+1:n) =  a(k+1:n, k+1:n) - a(k+1:n,k) * a(k,k+1:n);
               temp = eye(n);
               temp (k+1:n, k) =  a(k+1:n, k);
               L =  L*temp;
               b(k+1:n)   =  b(k+1:n) - a(k+1:n, k) * b(k);
               a(k+1:n, k) =  zeros(n-k, 1);
            else
                fprintf('pivot null sau foarte mic');
                return
            end
    end

            %Substitutia
    for i = 1: n
        if abs(a(i,i)) < EPS 
           fprintf('matricea prost conditionata')         
        end
    end
    b(n) = b(n)/a(n,n);
    for   i = n-1: -1 :1 
           sum  =  a(i, i+1:n) * b(i+1:n) ;
           b(i) =  (b(i) - sum) / a(i,i) ;
    end
    x = b;
end

function a = matCitire(n)
    a = zeros(n);
    for i = 1:n
        fprintf('linia %g:',i);
    a(i,:) = input(' ');
    end
end
       
%aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa