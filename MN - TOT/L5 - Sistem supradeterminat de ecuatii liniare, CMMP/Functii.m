#main

function tema2_p1()
  format long e ;
  n = input('system order = ');
  fprintf('a is \n');
  a = zeros(n, n);
  for i = 1:n

    fprintf('line %g:',i);
    a(i,:) = input(' ');

  endfor


  [L,U] =LU_matrix(a);

  # l*yk = ek
  # U* xk = yk;
 
  detA = det(U) * det(L);
  fprintf("det A = %g\n",detA);

  if(detA ~= 0) 
    E = zeros(n,1);
    E(1,1) = 1;
    inv = zeros(n,n);

    for i =1 : n
    
      X = ecuation_solver(L,E);
    
      Y = ecuation_solver(U,X);
    
      for j = 1:n
        inv(j,i) = Y(j,1);
      endfor
 
      E(i,1) = 0;
      E(i+1,1) = 1;
    endfor

    fprintf(" invert is\n");
    disp(inv);
  endif

endfunction 





#functie ce determina U  si L

function [L,U]=LU_matrix(A)

[n,n]=size(A);
L=eye(n);
 P=L; 
 U=A;
 
for k=1:n
    [pivot m]=max(abs(U(k:n,k)));
    m=m+k-1;
    if m~=k
        %  U
        temp=U(k,:);
        U(k,:)=U(m,:);
        U(m,:)=temp;
        %  Pivot
        temp=P(k,:);
        P(k,:)=P(m,:);
        P(m,:)=temp;
        if k >= 2
            temp=L(k,1:k-1);
            L(k,1:k-1)=L(m,1:k-1);
            L(m,1:k-1)=temp;
        endif
    endif
    for j=k+1:n
        L(j,k)=U(j,k)/U(k,k);
        U(j,:)=U(j,:)-L(j,k)*U(k,:);
    endfor
endfor
endfunction





#Functie ce rezolva sisteme de ecuatii

function F = ecuation_solver(a,b)
  EPS = 1.e-10;

  [n,n]=size(a);



  L = eye(n);

  for k = 1:n - 1

    [ml, ik] = max(abs(a(k:n, k)));
    ik = ik + (k - 1);

    if (ik ~= k)

        wmx = zeros(1, n);
        wmx = a(k, :);
        a(k, 🙂 = a(ik, :);
        a(ik, 🙂 = wmx;
        t = b(k);
        b(k) = b(ik);
        b(ik) = t;

    endif

    if (abs(a(k, k)) > EPS)
    
        a(k + 1:n, k) = a(k + 1:n, k) / a(k, k);
        a(k + 1:n, k + 1 : n) = a(k + 1:n, k + 1 : n) - a(k + 1:n, k) * a(k, k + 1:n);
        temp = eye(n);
        temp(k + 1:n, k) = a(k + 1:n, k);
        L = L * temp;
        b(k + 1:n) = b(k + 1:n) - a(k + 1:n, k) * b(k);
        a(k + 1:n, k) = zeros(n - k, 1);
    
    else
    
        fprintf("null pivor or very small \n STOP : algorithm");
        
    endif

  endfor

  for i = 1:n

    if (abs(a(i, i)) < EPS)
        fprintf("bad conditioned matrix");
    endif

  endfor

  b(n) = b(n) / a(n, n);
  for i = n - 1:-1 :1
    
        sum = a(i, i + 1:n) * b(i + 1:n);
        b(i) = (b(i) - sum) / a(i, i);
    
  endfor
  F = b;

endfunction