%Babiuc Petru 1108B
function [vect]=ValUngRot(h)
n=length(h(1,:));
m=length(h(:,1));
if n~=m || n<3
    fprintf('\n Dimensiuni invalide ale matricei!')
    vect=0;
    return;
end
clear m;
for i=3:n
    for j=1:i-2
        if h(i,j)~=0
            fprintf('\n Matricea nu e in forma superior Hessenberg!')
            vect=0;
            return;
        end
    end
end
vect=0;
for i=1:n-1
    if h(i+1,i)~=0
        r=sqrt(h(i,i)^2+h(i+1,i)^2);
        ck=h(i,i)/r;
        vect=[vect acos(ck)];
    end
end
n=length(vect);
vect=vect(2:n);