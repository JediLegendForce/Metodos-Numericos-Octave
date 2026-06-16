disp("METODO DE TAYLOR DE ORDEN 3")
f=input("Ingrese la funcion dy/dx=f(x,y)= ");
fderivada=input("Ingrese la primera derivada de f, f'= ");
fderivada2=input("Ingrese la segunda derivada de f, f''= ");
a=input("Ingrese el extremo inferior del intervalo, a= ");
b=input("Ingrese el extremo superior del intervalo, b= ");
W=input("Ingrese la solucion inicial de la EDO, W0= ");
h=input("Ingrese el salto h= ");

x=[a: h: b];
N=(b-a)/h;
factor=(h*h)/2;
factor2=(h*h*h)/6;

for i=1:N
  W=W+h*f(x(i), W)+factor*fderivada(x(i), W)+factor2*fderivada2(x(i), W)
endfor
