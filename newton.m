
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

