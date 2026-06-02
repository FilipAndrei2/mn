rel_date=1;
while(rel_date==1)
    set_date=input('Ce set de date doriti sa folositi? 1 sau 2?\n');
    if(set_date==1)
        ni=7;
        Heval=0.05;
        xi=zeros(ni,1);
        yi=zeros(ni,1);
        xi1=[-1,-0.96,-0.86,-0.79,0.22,0.5,0.93];
        yi1=[-1,-0.151,0.894,0.986,0.895,0.5,-0.306];
        for i=1:ni
            xi(i,1)=xi1(i);
            yi(i,1)=yi1(i);
        end;
    else
        ni=10;
        Heval=0.5;
        xi=zeros(ni,1);
        yi=zeros(ni,1);
        xi1=[3,5.4,8.8,12.2,14,17.8,20.6,21.3,23.6,26];
        yi1=[1540,1535,1530,1525,1520,1515,1510,1505,1500,1495];
        for i=1:ni
            xi(i,1)=xi1(i);
            yi(i,1)=yi1(i);
        end;
    end;
    rel_heval=1;
    while(rel_heval==1)
        xe=(xi(1):Heval:xi(ni))';
        npev=length(xe);
        if(xe(npev)<xi(ni))
            npev=npev+1;
            xe=[xe;xi(ni)];
        end;
        fprintf('Nr. puncte evaluare: %g\n',npev);
        mg=0;
        while(mg<1||mg>npev-1)
            fprintf('Introduceti MG\n')
            mg=input('');
        end;
        rel_mg=1;
        while(rel_mg==1)
            ye=zeros(npev,1);
            for ip=1:npev
                ye(ip)=INTPL(ni,xi,yi,mg,xe(ip));
                fprintf('xe(ip)=%g\nye(ip)=%g\n',xe(ip),ye(ip));
            end;
            rel_graf=1;
            while(rel_graf==1)
                clf;
                plot(xi,yi,'ob',xe,ye,'-r');
                grid on;
                xlabel('Axa X');
                ylabel('Axa Y');
                rel_graf=input('Doriti reluarea graficului?\n1-DA, 0-NU\n');
            end;
            if(set_date==2)
                p=polyfit(xi,yi,1);
                ye=polyval(p,xe);
                clf;
                plot(xi,yi,'ob',xe,ye,'-r');
                grid on;
                xlabel('Axa X');
                ylabel('Axa Y');
            end
            rel_mg=input('Doriti reluarea cu alt grad pentru polinom?\n1-DA, 0-NU\n');
        end;
        rel_heval=input('Doriti reluarea cu alt pas de evaluare?\n1-DA, 0-NU\n');
        if(rel_heval==1)
            heval=input('Introduceti pas de evaluare:\n');
        end;
    end;
    rel_date=input('Doriti reluarea programului?\nDA-1, NU-0\n');
end;
