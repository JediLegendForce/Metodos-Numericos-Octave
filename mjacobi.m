display("Metodo Jacobi\n\n\n")
#ingreso de datos
t=input("Ingrese tamaño de la matriz cuadrada = ");
p=1;
m=zeros(1,t+1,t);
for p=1:t
  m(:,:,p)=input("Ingrese la fila de la matriz _x+_y+_z+....=_ de la siguiente forma\n[(x),(y),(z),...,(=)]\n");
endfor
m
it=input("Ingrese el numero de iteraciones maximo deseado = ");
v=input("Ingrese el valor inicial _x+_y+_z de la siguiente forma\n[(x),(y),(z)]\n")
sr=input("Ingrese la solucion real _x+_y+_z de la siguiente forma\n[(x),(y),(z)]\nDe no poseer el resultado solo escribe 0\n")
if sr!=0
  er=input("Ingrese el valor del error epsilon = ");
endif
#reorden matriz

#reorden matriz
k=1;
l=zeros(1,t+1,t);
while k<=t
  sum=0;
  #este for solo saca la suma
  for o=1:t
    sum=sum+abs(m(1,o,k));
  endfor
#este otro consulta cual es la diagonal con sum como constante
  for o=1:t
    suma=sum-m(1,o,k);
    if abs(m(1,o,k))>suma
      k;
      l(:,:,o)=m(:,:,k);
    endif
  endfor
  k=k+1;
endwhile
l
#calculos
i=0
j=zeros(1,t);
while i<it
#iteracion
  i=i+1
  k=1;
  while k<=t
    res=0;
    for o=1:t
      res=res-(l(1,o,k)*v(o));
    endfor
    rest=0;
    div=0;
    rest=res+(l(1,k,k)*v(k))+l(1,t+1,k);
    div=rest/l(1,k,k);
    j(k)=div;
    k=k+1;
  endwhile
  j
#calculo error
  if sr!=0
    error=zeros(1,3);
    e=zeros(1,3);
    k=1;
    for k=1:t
      error(k)=abs(j(k))-abs(sr(k));
      e(k)=er;
    endfor
    error
    if abs(error)<er
      break
    endif
  endif
  display("\n\n")
  if i==it
    break
  endif
#2da iteracion en el ciclo
  i=i+1
  k=1;
  while k<=t
    res=0;
    for o=1:t
      res=res-(l(1,o,k)*j(o));
    endfor
    rest=0;
    div=0;
    rest=res+(l(1,k,k)*j(k))+l(1,t+1,k);
    div=rest/l(1,k,k);
    v(k)=div;
    k=k+1;
  endwhile
  v
#calculo del error
  if sr!=0
    error=zeros(1,3);
    e=zeros(1,3);
    k=1;
    for k=1:t
      error(k)=abs(v(k))-abs(sr(k));
      e(k)=er;
    endfor
    error
    if abs(error)<er
      break
    endif
  endif
  display("\n\n")
endwhile
