% Ejemplo de uso
x = [1978,1980,1982,1984,1986,1988];
y = [2.65,3.10,4.25,4.75,5.15,5.85];

x_interp = linspace(1970, 2000, 100);


function newton_interpolation(x, y, x_interp)
  n = length(x) - 1;
  div_diff = divided_differences(x, y);
  interp_vals = zeros(size(x_interp));

  for i = 1:length(x_interp)
    interp_vals(i) = evaluate_newton_poly(x, div_diff, x_interp(i));
  end

  plot(x, y, 'ro', x_interp, interp_vals, 'b-');
  xlabel('x');
  ylabel('y');
  legend('Data Points', 'Interpolation');
  title('Newton Interpolation');
end

function div_diff = divided_differences(x, y)
  n = length(x) - 1;
  div_diff = y;

  for j = 1:n
    for i = n+1:-1:j+1
      div_diff(i) = (div_diff(i) - div_diff(i-1)) / (x(i) - x(i-j));
    end
  end
end

function interp_val = evaluate_newton_poly(x, div_diff, x_val)
  n = length(x) - 1;
  interp_val = div_diff(n+1);

  for i = n:-1:1
    interp_val = interp_val * (x_val - x(i)) + div_diff(i);
  end
end

newton_interpolation(x, y, x_interp);

