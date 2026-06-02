function [ ye ] = INTPL( ni,xi,yi,mg,xe )
%UNTITLED2 Summary of this function goes here
%   Detailed explanation goes here
i=1;
while(i<=ni&&(xe>xi(i)))
    i=i+1;
end;
Indmax=fix(i+mg/2);
if(Indmax<=mg)
    Indmax=mg+i;
end;
if(Indmax>ni)
    Indmax=ni;
end;
Indmin=Indmax-mg;
a=1;
for i=Indmin:Indmax
    if(xe==xi(i))
        ye=yi(i);
        return;
    end;
    a=a*(xe-xi(i));
end;
ye=0;
for i=Indmin:Indmax
    PL=yi(i)*a/(xe-xi(i));
    for j=Indmin:Indmax
        if(i~=j)
            PL=PL/(xi(i)-xi(j));
        end;
    end;
    ye=ye+PL;
end;

end

