%%% Voda Georgian 1108A

global A
global B

%%% se ataseaza ecuatia diferentiala 
A = [0 1; -4 0];
B = [0 ; 3];
C = [1 0];

%%% capete de observare
ok = 0;
while ok == 0
    a0 = input('Capat de observare stanga =');
    b0 = input('Capat de observare dreapta =');
    if a0 < b0
        ok = 1;
    end
end

%%% capete de integrare
fprintf('\n\tInroduceti capetele de integrare:\n');
ok = 0;
while ok == 0
    ai = input('Capat de observare stanga ==');
    bi = input('Capat de observare dreapta=');
    if (ai<a0 || bi>b0 || ai>bi)
        return;
    else
        ok = 1;
    end
end
ok = 0;
while ok == 0
    h = input('Pas de integrare=');
    if rem(bi - ai, h) == 0
        ok = 1;
    end
end

t = a0 : h : b0;
np = length(t);
if t(np) ~= b0
    t = [t b0];
    np = np + 1;
end
x = zeros(2, np);
x(1, 1) = input('Conditia initiliala x1(0) = y(0) = ');
x(2, 1) = input('Conditia initiala x2(0) = yd(0) = ');

%%% cautare indexi

flag_a = 0;
flag_b = 0;
j = 1;
for i = 1 : np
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


%%% Taylor de ordin 2

for i = 2 : np
    x(:,i)=x(:,i-1)+h*FCT(x(:,i-1),t(i-1))+(h^2/2)*FCT_d(x(:,i-1),t(i-1));
end

fprintf('Sol ec. dif\n');
y = zeros(1, np);
y = C*x;

plot(t, y);