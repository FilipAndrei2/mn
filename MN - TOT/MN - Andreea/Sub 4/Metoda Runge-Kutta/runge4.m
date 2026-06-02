global u;
u = input('u = ');
y0 = input('y0 = ');

%%% pas de integrare
Hint = input('Pas integrare(Hint) = ');

%%% pas de afisare/tiparire
Htip = input('Htip = ');

%%% interval de observare
Hobs = input('Hobs = ');

Nstep = fix(Hobs / Hint);
Ntip = fix(Htip / Hint);
Np = fix(Nstep / Ntip) + 1;

%%% Initializari interogare
t0 = 0;
ys = zeros(1, Np);
timp = zeros(1, Np);
us = zeros(1, Np) + u;

timp(1) = t0;
ys(1) = y0;
t = t0;
x = y0;
kp = 1;
h = Hint;
fprintf('\nt = %g\ny = %g', t, y);

%%% Calcul integrare, metoda Runge-Kutta de ordin 4
for Kstep = 1 : Nstep
   t =  t + h;
   k0 = FCS(t, x);
   k1 = FCS(t + h/2, x + h/2 * k0);
   k2 = FCS(t + h/2, x + h/2 * k1);
   k3 = FCS(t + h, x + h * k2);
   x = x + 1/6 * (k0 + 2 * k1 + 2 * k2 + k3);
   if (rem(Kstep, Ntip) == 0)
       kp = kp + 1;
       timp(kp) = t;
       ys(kp) = x;
   end
end