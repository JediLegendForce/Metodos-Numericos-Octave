disp('*****METODO DE DIFERENCIAS DIVIDIDAS DE NEWTON*****')
disp('------------Ingrese los puntos por los que pasa f(x)--------------')
disp('-------------------------------------------------------------------')

  xi = input('Ingrese el vector de los valores de la abscisa x: ');
  yi = input('Ingrese el vector de los valores de la ordenada y: ');
  x = input('Valor de interpolación x0: ');
  n = length(xi); % tamaño del vector

% Primeras diferencias divididas
for i = 1:n-1
  F(i, 1) = (yi(i+1) - yi(i)) / (xi(i+1) - xi(i));

end

% Otras diferencias divididas
for j = 2:n-1
  %segunda, tercera,...dd
  for i = 1:n-j
    F(i, j) = (F(i+1, j-1) - F(i, j-1)) / (xi(i+j) - xi(i));
  endfor
endfor


%productoria
for i=[2:n]
  P(i)=1;
    for j=[1:i-1]
      P(i)=P(i)*(x-xi(j));
    endfor
endfor

syms x;
%el primer coeficiente
p = yi(1);

% Calcular el polinomio evaluado para mostrarlo
for i = 2:n
  term = 1;
  for j = 1:i-1
    term = term * (x - xi(j));
  end
  p = p + F(1, i-1) * term;
end

%el primer coeficiente
y=yi(1);
%polinomio evaluado para y
for i=[2:n]
y=y+F(1, i-1)*P(i);
endfor

% Expandir el polinomio
p = expand(p);


% Fórmula del polinomio de interpolación
polynomial_formula = ['P(x) = ', num2str(yi(1))];
for i = 2:n
    term = [' + (', num2str(F(1, i-1)), ')'];
    for j = 1:i-1
        term = [term, ' * (x - ', num2str(xi(j)), ')'];
    endfor
    polynomial_formula = [polynomial_formula, term];
endfor


disp('Fórmula del Polinomio de interpolación:');
disp(polynomial_formula);

% Mostrar el resultado final
disp('')
disp('Polinomio interpolado Simplificado:');
disp(p)
printf("\ny=%7.0f\n", y);

z=simplify(p);

plot(xi,yi,'*','linewidth',5)
grid on
hold on
ezplot(z, [min(xi), 2])
disp('')

%------------------------------------
disp('Tabla de diferencias divididas:');
fprintf('i\t xi(i)\t xi(i+j)\t F(i,j)\n');
for j = 1:n-1
  for i = 1:n-j
    fprintf('%d\t %f\t %f\t %f\n', i, xi(i), xi(i+j), F(i, j));
  end
end
