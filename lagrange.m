fprintf(' Polinomio de Interpolacion de Lagrange\n\n\n');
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
%pkg install -forge symbolic
%necesito el paquete pkg load symbolic
syms x;
p=0;
for k=1:n
L=1;
for i=1:n
if k~=i
L=L*(x-xa(i))/(xa(k)-xa(i));
endif
endfor
p=p+L*ya(k);
endfor
fprintf('\n Polinomio de interpolacion de Lagrange: \n')
p=expand(p)
z=simplify(p);
x=a;
p=eval(p)
plot(xa,ya,'*','linewidth',5)
grid on
hold on
#ezplot(z, [-10, 10])
ezplot(z, [0,max(xa)])

