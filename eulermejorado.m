disp('========METODO DE EULER MEJORADO===============')
f=input("Ingrese la funcion dy/dx-f(x, y)= ");
a=input("Ingrese el extremo inferior del intervalo, a= ");
b=input("Ingrese el extremo superior del intervalo, b= ");
W0=input("Ingrese la solucion inicial de la EDO, W0= ");
h=input("Ingrese el salto h= ");

x=[a: h: b]
N=(b-a)/h;
n=length(x) - 1;

tabla_resultados = zeros(n, 3);

for i=1:N
  W1=W0+h*f(x(i), W0);
  W2=W0+h*((f(x(i),W0)+f(x(i+1),W1))/2);

  tabla_resultados(i, 1) = i;
  tabla_resultados(i, 2) = W1;
  tabla_resultados(i, 3) = W2;

  W0=W1;
  W1=W2;
endfor

fprintf('Iteracion\t| W1\t\t| W2\n');
fprintf('---------------------------------------------------\n');
for i = 1:n
    fprintf('%d\t\t| %.4f\t| %.4f\n', tabla_resultados(i, 1), tabla_resultados(i, 2), tabla_resultados(i, 3));
end
