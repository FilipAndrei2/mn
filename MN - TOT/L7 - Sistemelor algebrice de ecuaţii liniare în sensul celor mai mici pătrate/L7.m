rel_syst=1;
while(rel_syst==1)
    m=input('Introduceti nr. de ecuatii:\n');
    n=input('Introduceti nr. de necunoscute:\n');
    a=zeros(m,n);
    rel_mat=1;
    while(rel_mat==1)
        for i=1:m
            fprintf('a = linia %g\n',i);
            a(i,:)=input('');
        end
        a
        rel_mat=input('Doriti reintroducerea matricei? 1-DA, 0-NU');
    end;
    [u,s,v]=svd(a);
    format long e;
    sv=diag(s)
    clear s;
    rel_eps_global=1;
    while(eps_prog==1)
        epslocal=1;
        while(epslocal==1)
            eps=input('eps:\n');
            fprintf('=EPS este= %g\n',eps);
            epslocal=input('Reintroducere EPS? 1=DA 0=NU\n');
        end
        p=0;
        tau=max(m,n)*sv(1)*eps;
        L=min(m,n);
        z=zeros(L,1);
        for i=1:L
            if(sv(i)>tau)
                p=p+1;
                z(i)=1/sv(i);
            else
                sv(i)=0;
            end
        end
        p_matlab=rank(a);
        fprintf('Rang calculat matricea a=%g\n',p);
        fprintf('Rang calculat functia rank=%g\n',p_matlab);
        fprintf('Valori singulare corectate\n');
        sv
        fprintf('Caracterizare matricea a:\n');
        if(p~=L)
            fprintf('matricea a: deficienta de rang\n');
        else
            fprintf('matricea a: de rang complet\n');
        end
        rel_tl=1;
        while(rel_tl==1)
            b=zeros(m,1);
            rel_mat=1;
            while(rel_mat==1)
                for i=1:m
                    fprintf('b - linia %g\n',i);
                    b(i,:)=input('');
                end
                b
                rel_mat=input('Reintroducere matricei 1=DA 0=NU\n');
            end;
            s=diag(z);
            x=v(:,1:L)*s*u(:,1:L)'*b;
            x_matlab = pinv(a)*b;
            r=b-a*x;
            r_matlab=b-a*x_matlab;
            nrez=norm(r,2);
            nrez_matlab=norm(r_matlab,2);
            fprintf('\nSolutii calculate prin algoritm:\n')
            x
            r
            nrez
            fprintf('\nSolutii calculate prin matlab:\n')
            x_matlab
            r_matlab
            nrez_matlab
            rel_tl=input('Doriti reluarea programului cu alt termen liber?\n1-DA, 0-NU\n');
        end;
        eps_global=input('Doriti reluarea programului cu alt parametru EPS?\n1-DA, 0-NU\n');
    end;
    rel_syst=input('Doriti reluarea programului?\n1-DA, 0-NU\n');
end;