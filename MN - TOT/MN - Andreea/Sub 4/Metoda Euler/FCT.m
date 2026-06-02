function [z] = FCT(x,t)
    global A
    global B
    z=A*x+B*u(t);
end

