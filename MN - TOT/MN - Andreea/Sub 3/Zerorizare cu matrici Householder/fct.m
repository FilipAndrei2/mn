function [] = fct()
%Voda Georgian 1108A

	flag = 0;
	while flag == 0
		m = input('Introduceti nr. de linii:');
		n = input('Introduceti nr. de coloane:');
		if (m > n && m >= 2 && n >= 2)
			flag = 1;
		end
	end

	for i=1:m
		fprintf('Linia %g: ',i);
		a(i, :) = input('');
	end

	%verificare daca sunt elemente nenule sub sub-diagonala principala
	for i = 3 : m
		for j = 1 : i - 2
			if a(i, j) ~= 0
				fprintf('Matricea nu este in forma superior Hessenberg\n');
				return
			end
		end
	end

	%zerorizare elemente de sub diagonala principala prin matrici Householder
	u = zeros(m,n);
	beta = zeros(n,1);
	for k = 1 : n
		sum = sqrt(a(k : m, k)'*a(k:m, k));
		if a(k, k)>=0
			semn = 1;
		else
			semn = -1;
		end
		sigma = semn * sum;
		u(k, k) = a(k, k) + sigma;
		u(k + 1 : m, k) = a(k + 1 : m, k);
		beta(k) = sigma * u(k, k);
		a(k, k) = -sigma;
		a(k + 1 : m, k) = zeros(m - k, 1);
		for j = k + 1 : n
			sum = u(k : m, k)' * a(k : m, j);
			tau = sum/beta(k);
			a(k : m, j) = a(k : m, j) - tau * u(k : m, k);
		end
		fprintf('k=%g',k);
		a
	end

end

