rel_prog=1;
while(rel_prog==1)
    eps=input('Introduceti valoarea EPS:\n');
    eps=1.e-7;
    rel_grafic=1;
    while(rel_grafic==1)
        xi=input('Introduceti capatul stang al intervalului:\n');
        xf=input('Introduceti capatul drept al intervalului:\n');
        he=input('Introduceti pas evaluare functie;\n');
        xe=xi:he:xf;
        np=length(xe);
        if(xe(np)<xf)
            xe=[xe xf];
            n=np+1;
        end;
        ye=FCE(xe);
        plot(xe,ye);
        grid on;
        xlabel('x');
        ylabel('y');
        rel_grafic=input('Reluare vizualizarii?\nDA - 1, NU - 0\n');
    end;
    rel_Muller=1;
    while(rel_Muller==1)
        x0=input('Introduceti x0:\n');
        x1=input('Introduceti x1:\n');
        x2=input('Introduceti x2:\n');
        f0=FCE(x0);
        f1=FCE(x1);
        f2=FCE(x2);
        iter=0;
        xr=x2;
        fr=f2;
        while(abs(fr)>eps)
            iter=iter+1;
            if(x2>x0)
                t=x2;
                x2=x0;
                x0=t;
                t=f2;
                f2=f0;
                f0=t;
            end;
            if(x0>x1)
                t=x0;
                x0=x1;
                x1=t;
                t=f0;
                f0=f1;
                f1=t;
            end
            if(x2>x1)
                t=x2;
                x2=x1;
                x1=t;
                t=f2;
                f2=f1;
                f1=t;
            end;
            h1=x1-x0;
            if(abs(h1)<eps)
                fprintf('h1-nul, algoritmul nu converge\nSTOP ALGORITM\n');
                return;
            end;
            h2=x0-x2;
            r=h2/h1;
            d=r*(r+1)*(h1^2);
            if(abs(d)<eps)
                fprintf('numitor nul pentru a\nSTOP ALGORITM\n');
                return;
            end;
            a=(r*f1-f0*(1+r)+f2)/d;
            b=(f1-f0-a*(h1^2))/h1;
            c=f0;
            delta=b^2-4*a*c;
            if(delta<=0)
                fprintf('radacini complexe sau confundate\nSTOP ALGORITM\n');
                return;
            end;
            if(b>=0)
                d=b+sqrt(delta);
            else
                d=b-sqrt(delta);
            end;
            if(abs(d)<eps)
                fprintf('numitor nul pentru xr\nSTOP ALGORITM\n');
                return;
            end;
            xr=x0-(2*c)/d;
            fr=FCE(xr);
            if(xr>x0)
                x1=xr;
                f1=fr;
            else
                x2=xr;
                f2=fr;
            end;
            fprintf('iter = %g\n',iter);
            fprintf('xr = %g\n',xr);
            fprintf('fr = %g\n',fr);
        end;
        fprintf('nr total iteratii = %g\n',iter);
        fprintf('solutie xr = %g\n',xr);
        fprintf('valoare functie fr = %g\n',fr);
        rel_muller=input('Reluare cu alte estimari?\n DA - 1, NU - 0\n');
    end;
    rel_prog=input('Realuare intregul program? \n Da  -  1, NU - 0\n');
end;
    
    
        