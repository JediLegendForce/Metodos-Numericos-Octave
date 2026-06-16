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

