opcion=0;
opcionderivada=0;
opcionintegral=0;

while(opcion!=3)
# Menu principal
disp('* * * * * D E R I V A D A S  I N T E G R A L E S  * * * * *')
disp('1. Derivadas')
disp('2. Integrales')
disp('3. Salir')
opcion=input('Ingresar una opcion: ');
disp("")
disp("")

# Menu de derivadas
if(opcion == 1)
opcionderivada=0;

while(opcionderivada != 2)

disp('* * * * * D E R I V A D A S * * * * *')
disp('1. Metodo de Diferenciacion Numerica')
disp('2. Regresar al menu principal')
opcionderivada=input('Ingresar una opcion de derivadas: ');
disp("")
disp("")

#Metodo de diferenciacion numerica
if(opcionderivada==1)
disp('Metodos de diferenciacion numerica')
f = input("Ingrese la funcion f(x) a derivar: ");
x0 = input("Ingrese el extremo inferior donde quiere evaluar: ");
xf = input("Ingrese el extremo superior donde quiere evaluar: ");
h = input("Ingrese el valor de h, recuerde que debe tender a cero: ");

while (h <= 0 || h >= 1)
    h = input("Ingrese el valor de h, recuerde que debe tender a cero: ");
end

x = x0:h:xf;
n = length(x);

tabla_resultados = zeros(n, 4);  % Crear una matriz para almacenar los resultados

for i = 1:n
    % DD hacia adelante
    derivada1 = (f(x(i) + h) - f(x(i))) / h;

    % DD hacia atrás
    derivada2 = (f(x0) - f(x(i))) / h;

    % DD centradas
    derivada3 = (f(x0 + h) - f(x0 - h)) / (2 * h);

    % Guardar los resultados en la matriz
    tabla_resultados(i, 1) = i;  % Iteración
    tabla_resultados(i, 2) = derivada1;
    tabla_resultados(i, 3) = derivada2;
    tabla_resultados(i, 4) = derivada3;
end

% Mostrar los resultados en forma de tabla
fprintf('Iteracion\t| Derivada1\t| Derivada2\t| Derivada3\n');
fprintf('---------------------------------------------------\n');
for i = 1:n
    fprintf('%d\t\t| %.4f\t| %.4f\t| %.4f\n', tabla_resultados(i, 1), tabla_resultados(i, 2), tabla_resultados(i, 3), tabla_resultados(i, 4));
end

#-----------------------------------------------------

# Regreso al menu principal
elseif(opcionderivada == 2)
disp("")
disp("")
endif

endwhile

disp("")
disp("")

# Menu de integrales
elseif(opcion == 2)
opcionintegral = 0;

while(opcionintegral != 5)

disp('* * * * * I N T E G R A L E S * * * * *')
disp('1. Metodo del Trapecio')
disp('2. Metodo del Trapecio Mejorado')
disp('3. Regla de Simpson')
disp('4. Regla 3/8 de Simpson')
disp('5. Regresar al menu principal')
opcionintegral=input('Ingresar una opcion de integrales: ');
disp("")
disp("")

# Metodo del trapecio
if(opcionintegral == 1)
disp(" METODO DEL TRAPECIO ")
disp(" ")
f=input("Ingrese la funcion f(x) a integrar: ");
a=input("Ingrese el valor del limite inferior: ");
b=input("Ingrese el valor del limite superior: ");
disp(" ")
disp(" ")

h=b-a;
x0=a;
fx0=f(x0);
x1=b;
fx1=f(x1);
ifx=(h/2)*(fx0+fx1);
disp("El resultado de integrar la funcion f(x) con la regla del trapecio es: ")
ifx
disp(" ")

disp("")
disp("")

# Metodo del trapecio mejorado
elseif(opcionintegral == 2)
disp(" METODO DEL TRAPECIO MEJORADO ")
disp(" ")
f=input("Ingrese la funcion f(x) a integrar: ");
a=input("Ingrese el valor del limite inferior: ");
b=input("Ingrese el valor del limite superior: ");
N=input("Ingrese el número de particiones N:");
disp(" ")
disp(" ")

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

disp("")
disp("")

# Regla de Simpson
elseif(opcionintegral == 3)
disp(" REGLA DE SIMPSON ")
disp(" ")
f=input("Ingrese la funcion f(x) a integrar: ");
a=input("Ingrese el valor del limite inferior: ");
b=input("Ingrese el valor del limite superior: ");
disp(" ")
disp(" ")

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

disp("")
disp("")

# Regla 3/8 de Simpson
elseif(opcionintegral == 4)
disp(" REGLA 3/8 DE SIMPSON ")
disp(" ")
f=input("Ingrese la funcion f(x) a integrar: ");
a=input("Ingrese el valor del limite inferior: ");
b=input("Ingrese el valor del limite superior: ");
disp(" ")
disp(" ")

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
disp(" ")

disp("")
disp("")

# Regreso al menu principal
elseif(opcionintegral == 5)

disp("")
disp("")
endif

endwhile

disp("")
disp("")
elseif(opcion == 3)
disp('FIN DEL PROGRAMA')

disp("")
disp("")
else
disp("Opcion invalida! Intentelo de nuevo")
disp("")
disp("")
endif

endwhile
