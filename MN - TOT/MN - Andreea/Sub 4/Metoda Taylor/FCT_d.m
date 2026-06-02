function [z] = FCT_d(x,t)
    global A
    global B
    z=A*FCT(x,t)+B*u_d(t);
end

