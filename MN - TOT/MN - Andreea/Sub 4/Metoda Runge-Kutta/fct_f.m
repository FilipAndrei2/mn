function f = fct_f(t, x)
u = fct_u(t);
f(1) = x(2);
f(2) = -3 * x(1) - 2 * x(2) + u;
end