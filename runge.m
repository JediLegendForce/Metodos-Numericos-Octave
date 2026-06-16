disp ("METODO NUMERICO DE RUNGE-KUTTA DE ORDEN 4")
disp("---------------------------------------------")
f=input ("Ingrese la funcion dy/dx=f(x, y)= ");
g=input ("Ingrese la solucion analitica de la EDO g= ");
a=input ("Ingrese el extremo inferior de [a ,b], a= ");
b=input ("Ingrese el extremo superior de [a,b], b= ");
w=input ("Ingrese la solucion inicial w0= ");
h=input ("Ingrese el salto de los puntos mallas, h= ");

%Calculo el numero de particiones N
N=(b-a)/h;
disp("")
disp ("Las soluciones se buscaron en los sigulentes puntos mallas")
t=[a:h:b]

n=length(t) - 1;

tabla_resultados = zeros(n, 2);

for i=1:N

K1=h*f(t(i), w);
K2=h*f(t(i) +h/2, w+K1/2);
K3=h*f(t(i) +h/2, w+K2/2);
K4=h*f(t(i) +h, w+K3);
#disp("                       ")
#fprintf ('ITERACION  %5.li',i)
#disp("   ");
disp("----------------------------------------")
w=w+(K1+2*K2+2*K3+K4)/6;

  tabla_resultados(i, 1) = i;
  tabla_resultados(i, 2) = w;
#fprintf ('SOLUCION ANALITICA  %5.li',i)
%g(t(i+1))
endfor

fprintf('Iteracion\t| W\n');
fprintf('---------------------------------------------------\n');
for i = 1:n
    fprintf('%d\t\t| %.4f\n', tabla_resultados(i, 1), tabla_resultados(i, 2));
end


