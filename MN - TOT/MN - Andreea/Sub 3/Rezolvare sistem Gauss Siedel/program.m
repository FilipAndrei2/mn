x0=zeros(2,1);
xv=zeros(2,1);
xn=zeros(2,1);
aux=zeros(2,1);

x0(1)=input('x10=');
x0(2)=input('x20=');

eps=input('eps=');

vninf=1;
k=0;
f=fct(x0);
sf=max(abs(f));
xn=x0;

while(vninf>eps && sf>eps)
    xv=xn;
    f=fct(xv);
    xn(1)=f(1);
    aux(1)=xn(1);
    aux(2)=xv(2);
    f=fct(aux);
    xn(2)=f(2);
    
    vninf=norm(xn-xv,2);
    f=fct(xn);
    sf=max(abs(f));
end

xn