x = zeros(2, 1);
f = zeros(2, 1);

x(1) = input('y(t0) = ');
x(2) = input('yderivat(t0) = ');

stg = input('stg = ');
drt = input('drt = ');

ok = 0;
while(ok == 0)
	fprintf('\nInroduceti capetele de integrare:\n');
	ai = input('Capat stg integrare=');
	bi = input('Capat drt integrare=');
	if (ai < stg || bi > drt || ai > bi)
		ok = 0;
	else
		ok = 1;
	end
end

%%% pas de integrare
h = input('h=');

if(h > drt || stg + h > drt)
    fprintf('h este prea mare');
    return;
end

%%% inititializare conditii initiale
timp = stg : h : drt;
n = length(timp);
if timp(n) ~= drt
    timp=[timp drt];
    n = n + 1;
end

y = zeros(1, n);
t = 0;
Htip = input('Htip = ');
kp = 1;
timp(1) = stg;
Nstep = fix(drt / h);
Ntip = fix(Htip / h);
Np = fix(Nstep / Ntip);

%%% cautare indexi

flag_a = 0;
flag_b = 0;
for i = 1 : n
	if t(i) == ai
		ap = i;
		flag_a = 1;
	end
	if t(i) == bi
		bp = j;
		flag_b = 1;
	end
end
if flag_a == 0 || flag_b == 0
	fprintf('Nu am putut gasi indexi');
	return;
end


for k = 1:Nstep
    t = t + h;
    k1 = h * fct_f(t, x);
    k2 = h * fct_f(t + h, x + k1);
    x = x + 0.5 * (k1+k2);
    if(rem(k, Ntip) == 0)
        kp = kp + 1;
        timp(kp) = t;
        y(kp) = x(1);
    end
end