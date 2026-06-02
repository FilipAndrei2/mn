vinf = 1;
iter = 0;
EPS = input('EPS = ');
n = input('n = ',n);
while (vinf > EPS) && (iter < max_iter)
  iter = iter + 1;
  xv = zeros(n,1);
  xv = xn;
  for i=1:n 
    sum = 0;
    for j=1:i-1 
      sum = sum + a(i,j) * xv(j);
    end
    for j=i:n 
      sum = sum + a(i,j) * xv(j);
    end
  end
vinf = max(abs(xn - xv));
printf('iter = ', iter);
printf('xn = ', xn);
printf('vinf = ', vinf);
x = a\b;
format short;
iter
xn
x
endwhile