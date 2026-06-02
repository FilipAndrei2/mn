nn = diag(diag(a));
p = nn - a;
g = inv(nn) * p;
valp = eig(g);
ro = max(abs(valp));
printf('Raza spectrala matrice convergenta, ro = ',ro);
if(ro < 1)
  printf('Metoda converge!');
else
  printf('Metoda nu converge!');