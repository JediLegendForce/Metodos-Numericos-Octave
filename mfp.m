disp('-----Metodo de falsa posicion------')
f=input("Ingrese f(x)= ");

a=input("Ingrese de [a,b] a= ");
b=input("Ingrese de [a,b] b= ");
while(a==b || a>b)
disp('Ingrese intervalos diferentes correctamente')
a=input("Ingrese de [a,b] a= ");
b=input("Ingrese de [a,b] b= ");
endwhile

e=input("Ingrese el valor de tolerancia e= ");
while(e < 0 || e > 1)
disp('Ingrese un valor de tolerancia entre 0 y 1')
e=input("Ingrese el valor de tolerancia e= ");
endwhile

fa=f(a);
fb=f(b);

if(fa*fb<0)
p=((a*fb)-(b*fa))/(fb-fa)
fp=f(p)

while(abs(fp) > e)
fa=f(a);
fb=f(b);

if(fa*fp<0)
b=p;
fb=f(b);
else
a=p;
fa=f(a);
endif

p=((a*fb)-(b*fa))/(fb-fa)
fp=f(p)

endwhile

else
disp('No existe la solucion con el metodo de falsa posicion')
endif
