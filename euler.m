disp('========METODO DE EULER===============')
f=input("Ingrese la funcion dy/dx-f(x, y)= ");
a=input("Ingrese el extremo inferior del intervalo, a= ");
b=input("Ingrese el extremo superior del intervalo, b= ");
W=input("Ingrese la solucion inicial de la EDO, W0= ");
h=input("Ingrese el salto h= ");

x=[a: h: b]
N=(b-a)/h;

for i=1:N
  W=W+h*f(x(i), W)
endfor

