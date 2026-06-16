opcion=0;

while(opcion!=3)

disp('* * * * * M E T O D O S  A B I E R T O S * * * * *')
disp('1. Metodo de Newton')
disp('2. Metodo de la Secante')
disp('3. Salir')
opcion=input('Ingresar una opcion: ')
disp("")
disp("")

if(opcion == 1)
disp('----Metodo de Newton----')
f=input("Ingrese la funcion f(x)= ")
xo=input("Ingrese el valor inicial xo= ")
e=input("Ingrese el valor de tolerancia e= ")
g=input("Ingrese la primera derivada de f(x), que es g(x) ") %g=f prima
n=input("Ingrese el numero de iteraciones maximo n= ")

disp('--------------------------------------------')
while(n<=0)
disp("El No. de iteraciones debe ser mayor que 0")
n=input("Ingrese el numero de iteraciones maximo n= ")
endwhile

fx=f(xo)
dfx=g(xo)
i=0;
r=abs(fx); %respuesta evaluada en valor absoluto

while(r>=e)
disp('----------ITERACION--------------')
i=i+1
if(dfx==0)
disp("Con este metodo no se puede converger a la solucion")
break
endif
x=xo-(fx/dfx) %solucion general x1,x2,...
xo=x
fx=f(xo)
r=abs(fx);
dfx=g(xo)
if (i==n)
disp("Limite de iteraciones alcanzado")
break
endif
endwhile
disp('---------------------------------------------------')
disp("La solucion aproximada es: ")
x

disp("")
disp("")
elseif(opcion == 2)
disp('----Metodo de la Secante----');
f=input("Ingrese la funcion f(x) = ");
x0 = input("Ingrese el valor inicial x0 = ");
x1 = input("Ingrese el valor inicial x1 = ");
e = input("Ingrese el vaor de tolerancia e = ");
n = input("Ingrese el numero de iteraciones maximo n = ");

disp('-----------------');
while(n <= 0)
  disp("El numero de iteraciones debe ser mayor que 0");
  n = input("Ingrese el numero de iteraciones maximo n = ");
endwhile

fx0 = f(x0);
fx1 = f(x1);
i = 0;
r = abs(fx1);

while(r >= e)
  disp('-----ITERACION-----');
  i = i + 1
  x2 = ((x0 * f(x1)) - (x1 * (f(x0)))) / (f(x1) - f(x0))
  x0 = x1
  x1 = x2
  fx0= f(x0);
  fx1 = f(x1);
  r = abs(f(x2))
  if (i == n)
    disp('Limite de iteaciones alcanzado')
    break
  endif
endwhile
disp('-------------------------------');
disp('La solucion aproximada es: ');
x2

disp("")
disp("")
elseif(opcion == 3)
disp("Fin del programa")

disp("")
disp("")
else
disp("Opcion invalida! Intentelo de nuevo")
disp("")
disp("")
endif

endwhile
