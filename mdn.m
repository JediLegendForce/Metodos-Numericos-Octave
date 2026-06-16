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
