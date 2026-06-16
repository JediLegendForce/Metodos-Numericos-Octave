fprintf(' Polinomio de Interpolacion Lagrange/Newton\n\n\n');
xa=input('Ingrese los valores para x [ , , , ]:');
ya=input('Ingrese los valores para y [ , , , ]:');
n=length(xa);
m=length(ya);
while(n~=m)
fprintf('error x, y, deben ser de la misma longitud\n\n\n');
xa=input('Ingrese los valores para x [ , , , ]:');
ya=input('Ingrese los valores para y [ , , , ]:');
n=length(xa);
m=length(ya);
endwhile
a=input('Ingrese el valor de interpolacion: ');

#koeficientes=zeros(n,2);

syms x;
p=0;
for k=1:n
L=1;
for i=1:n
if k~=i
L=L*(x-xa(i))/(xa(k)-xa(i));
endif
#f=L(xa(i))
#koeficientes(k,1)=L;
endfor
p=p+L*ya(k);
endfor

xl=1
n=length(xa); %tamano del vector

%Primeras diferencias divididas
for i=[1:n-1]
  F(i, 1)=(ya(i+1)-ya(i))/(xa(i+1)-xa(i));
endfor

%otras diferencias divididas
for j=[2:n-1]
  %segunda, tercera,...dd
  for i=[1:n-j]
    F(i, j)=(F(i+1, j-1)-F(i, j-1))/(xa(i+j)-xa(i));
  endfor
endfor


%productoria
for i=[2:n]
  P(i)=1;
  for j=[1:i-1]
    P(i)=P(i)*(xl-xa(j));
  endfor
endfor

%el primer coeficiente
y=ya(1)
koeficientes(1,2)=y;

%polinomio evaluado
for i=[2:n]
  y=y+F(1, i-1)*P(i)
  koeficientes(i,2)=y;
endfor


%se muestra el resultado final solamente
printf('y: ')
y

fprintf('\n Polinomio de interpolacion de Lagrange: \n')
p=expand(p)
z=simplify(p);
x=a;
p=eval(p)
plot(xa,ya,'*','linewidth',5)
grid on
hold on
#ezplot(z, [-10, 10])
ezplot(z, [min(xa),max(xa)])

disp("Matriz resultante:");
disp(koeficientes);
