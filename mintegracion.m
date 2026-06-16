disp(" ALGUNOS METODOS NUMERICOS DE INTEGRACION ")
disp(" ")
f=input("Ingrese la funcion f(x) a integrar: ");
a=input("Ingrese el valor del limite inferior: ");
b=input("Ingrese el valor del limite superior: ");
N=input("Ingrese el número de particiones N:");
disp(" ")
disp(" ")

%METODO TRAPECIO
disp("METODO DEL TRAPECIO")
h=b-a;
x0=a;
fx0=f(x0);
x1=b;
fx1=f(x1);
ifx=(h/2)*(fx0+fx1);
disp("El resultado de integrar la funcion f(x) con la regla del trapecio es: ")
ifx
disp(" ")

%METODO TRAPECIO MEJORADO
disp("METODO DEL TRAPECIO MEJORADO")
h=(b-a)/N;
aprox=f(a)+f(b);
for i=1: N-1
x=a+i*h;
aprox=aprox+2*f(x);
end
aprox=(h/2)*aprox;
disp("El resultado de integrar la funcion f(x) con la regla del trapecio mejorado es: ")
aprox
disp(" ")

%REGLA DE SIMPSON
disp("REGLA DE SIMPSON")
h=(b-a)/2
x0=a;
fx0=f(x0);
x1=x0+h;
fx1=f(x1);
x2=x1+h;
fx2=f(x2);
ifx=(h/3)*(fx0+4*fx1+fx2);
disp("El resultado de integrar la funcion f(x) con la regla de Simpson es: ")
ifx
disp(" ")

%REGLA 3/8 DE SIMPSON
disp("REGLA 3/8 DE SIMPSON")
h=(b-a)/3
x0=a;
fx0=f(x0);
x1=x0+h;
fx1=f(x1);
x2=x1+h;
fx2=f(x2);
x3=x2+h;
fx3=f(x3);
ifx=(3*h/8)*(fx0+3*fx1+3*fx2+fx3);
disp("El resultado de integrar la funcion f(x) con la regla de Simpson es: ")
ifx
