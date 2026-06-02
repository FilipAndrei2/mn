EPS = input('EPS = ');
max_iter = input ('Iter.maxime = ');
ret1 = 0;
ret2 = 0;
while ret1 == 0
  retr2 = 0;
  n = 0;
  while n <= 2
    n = input('n = ');
  endwhile
  ret3 = 0;
  while ret3 == 0
    ret3 = 1;
    a = zeros(n, n);
    fprintf("a = \n");
    for i = 1:n
      fprintf("linia %f\n", 1);
      a(i, :) = input(' ');
    end
    for i == 1: n
      if a(i, i) < EPS
        fprintf("Element mic de pe diagonala");
        ret3 = 0;
      endif
    endfor
    b = zeros (n, 1);
    fprintf ("b = \n");
    for i = 1:n
      fprintf("liniia %g\n", i);
      b(i, :) = input (' ');
    endfor
    while ret2 == 0
      xn = zeros(n, 1);
      for i = 1:n
        fprintf("linia %g\n", i);
        xn(i, :) = input(' ');
      endfor
      nn = diag(diag(a));
      p = nn - a;
      g = inv(nn) * p;
      valp = eig(g);
      ro = max(abs(valp));
      fprintf("Raza spectrala matrice de convergenta, ro = %g", ro);
      if(ro < 1)
        fprintf("Metoda converge");
      else
        fprintf("Metoda nu converge");
      endif
      vinf = 1;
      iter = 0;
    endwhile
  endwhile
endwhile
%neterminat