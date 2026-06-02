global a u;
npmax=200
rel3=1;
while(rel3==1)
    a=input('\n a=');
    while(a==0)
        a=input('\n reintroduceti a=');
    end
    rel4=1;
    while(rel4==1)
        u=input('\n y0=');
        y0=input('\n y0=');
        
        rel5=1;
        while(rel5==1)
            hint=input('\n hint =');
            htip=input('\n htip=');
            hobs=input('\n hobs=')
            nstep=fix(hobs/hint);
                ntip=fix(htip/hint);
                np=fix(nstep/ntip)+1
                if(np>npmax)
                rel5=1;
                end
                t0=0;
                h2=hint/2;
                h6=hint/6;
                ys=zeros(1,np);
                us=zeros(1,np);
                for(i=1:np)
                    us(i)=u;
                end
                timp(1)=t0;
                ys(1)=y0;
                t=t0;
                y=y0;
                kp=1;
                h=hint;
                fprintf('\n t=%g,y=%g',t,y);
                for(kstep=1:nstep)
                    t=t+hint;
                    r1=FCS(t,y);
                    r2=FCS(t+h2,y+h2*r1);
                    r3=FCS(t+h2,y+h2*r2);
                    r4=FCS(t+h,y+h*r3);
                    y=y+h6*(r1+2*r2+2*r3+r4);
                    if(rem(kstep,ntip)==0)
                        kp=kp+1;
                        timp(kp)=t;
                        ys(kp)=y;
                        fprintf('\n t=%g,y=%g',t,y);
                    end
                end
                plot(timp,us,'-r',timp,ys,'--b');
                fprintf('\n reluare program de la 5')
                rel5=input('n\ 1-da,0-nu');
        end
        fprintf('\n reluare program de la 4');
        rel=input('\n 1-da,0-nu');
    end
    fprintf('\n reluare program de la 3');
    rel3=input('\n 1-da,0-nu');
end
                