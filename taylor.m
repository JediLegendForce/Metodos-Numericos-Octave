disp("METODO DE TAYLOR DE ORDEN 2")
f=input("Ingrese la funcion dy/dx=f(x,y)= ");
fderivada=input("Ingrese la primera derivada de f, f'= ");
a=input("Ingrese el extremo inferior del intervalo, a= ");
b=input("Ingrese el extremo superior del intervalo, b= ");
W=input("Ingrese la solucion inicial de la EDO, W0= ");
h=input("Ingrese el salto h= ");

x=[a: h: b];
N=(b-a)/h;
factor=(h*h)/2;

n=length(x) - 1;

tabla_resultados = zeros(n, 2);

for i=1:N
  W=W+h*f(x(i), W)+factor*fderivada(x(i), W)

  tabla_resultados(i, 1) = i;
  tabla_resultados(i, 2) = W;
endfor

fprintf('Iteracion\t| W0\n');
fprintf('---------------------------------------------------\n');
for i = 1:n
    fprintf('%d\t\t| %.4f\n', tabla_resultados(i, 1), tabla_resultados(i, 2));
end

