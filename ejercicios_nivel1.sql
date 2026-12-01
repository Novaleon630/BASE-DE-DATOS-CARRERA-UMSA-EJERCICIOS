select * from estudiante 

/*descripcion de la tabla*/
desc (RELACION)

select nombre 
from estudiante xp
where nacionalidad like 'BO%' and sexo like 'MASCULINO'
order by xp.nombre

/*Ejercicio 1. Desplegar la sigla, la descripción y los 
créditos de las materias
 que tengan más de 4 créditos, ordenadas por descripción.*/

select sigla, descripcion, credito
from materia
where credito > 4
order by descripcion

/*Ejercicio 2. Listar paterno, materno y nombre de 
los docentes de sexo FEMENINO, ordenados por paterno.*/

select paterno, materno, nombre
from docente 
where sexo like 'FEMENINO'
order by paterno

/*Ejercicio 3. Mostrar el idaula y el tipo 
de las aulas con capacidad entre 30 y 60 personas.*/
select idaula, tipo
from aula
where capacidad >= 30 and capacidad <= 60

/*Ejercicio 4. Listar el nombre y apellido de los estudiantes de 
nacionalidad BOLIVIANA o ARGENTINA de sexo FEMENINO.*/
/*distinct sirve para que no haya tuplas duplicadas?*/
select nombre, apellido
from estudiante
where (nacionalidad like 'BOLIVIANA' or nacionalidad like 'ARGENTINA') 
and sexo like 'FEMENINO';
/*lo que hice en el 4to ejercicio fue que debe cumplir la primera condicion
y despues la otra, por eso use los parentesis para la prioridad)
*/
/*Ejercicio 5. Desplegar apellido, nombre y fecha de 
nacimiento de los estudiantes 
cuyo apellido empiece con ‘M’ y que hayan nacido antes del año 2000.*/

SELECT apellido, nombre, fecnaci
FROM   estudiante
WHERE  apellido LIKE 'M%'
  AND  to_char(fecnaci, 'YYYY') < '2000';

/*Ejercicio 6. Mostrar sin repetir las horas (horas) 
que aparecen en la tabla PARALELO, de menor a mayor.*/

select distinct horas
from paralelo 
order by horas
/*Ejercicio 7. Listar la descripción y el
 semestre de las materias que tienen un paralelo ‘B’.*/
/*juntar 2 o tres tablas*/
/*esta parte aun tengo falencias pero eso no signifique que no entienda del 
todo y esto lo que hice*/
/*unir las dos siglas*/
select descripcion, semestre
from materia xm join paralelo xp on xm.sigla = xp.sigla
where xp.idparalelo like 'B'

/*Ejercicio 8. Listar sin repetir el paterno y el 
nombre de los docentes que dictan paralelos de más de 9 horas.*/

select distinct paterno, nombre
from docente xd join paralelo xp on xd.iddoc = xp.iddoc
where xp.horas > 9
/*si no hay disticnt se repiten las tuplas*/

/*Ejercicio 9. Listar la descripción de la materia y
 el apellido de los estudiantes que tienen nota3 menor a 51.*/

select descripcion, apellido
from estudiante xe join inscrito xi on xe.idestu = xi.idestu 
join materia xm on xm.sigla = xi.sigla
where xi.nota3 < 51


/*Ejercicio 10. Listar el paterno y el nombre
 de los docentes que coordinan materias con más de 4 créditos.*/
/*paralelo, materia, docente*/
select distinct xd.paterno, xd.nombre
from materia xm join docente xd on xd.iddoc = xm.iddoc_cordi
where xm.credito > 4
 /*Ejercicio 11. Listar el apellido y el nombre de los estudiantes 
 inscritos en paralelos que se dictan en aulas de capacidad mayor a 50.*/
 select apellido, nombre
 from estudiante xe join inscrito xi on xe.idestu = xi.idestu 
 join paralelo xp on xp.idparalelo = xi.idparalelo 
 join aula xa on xa.idaula = xp.idaula
 where xa.capacidad > 50 
/*Ejercicio 12. Listar el apellido de los estudiantes 
inscritos en ‘INTRODUCCION A LA INFORMATICA’ con nota1 mayor a 70.*/
select apellido,
from estudiante xe join inscrito xi on xe.idestu = xi.idestu
join materia xm on xm.sigla = xi.sigla
where xm.descripcion = 'INTRODUCCION A LA INFORMATICA' and xi.nota1 > 70

/*desplegar la descripcion de la materias en la cuales 
cursan estudiantes de nacionalidad 'URUGUAYA'*/
/*uso de las tres tablas*/
select distinct xm.descripcion
from estudiante xe join inscrito xi on xe.idestu = xi.idestu
                   join materia xm on xm.sigla = xi.sigla
where xe.nacionalidad like 'URUGUAYA'
order by xm.descripcion

/*tablas temporales*/

select  distinct xm.descripcion
from materia xm join (select xi.sigla
                      from estudiante xe join inscrito xi on xe.idestu = xi.idestu
                      where xe.nacionalidad like 'URUGUAYA') 
tmp on xm.sigla = tmp.sigla
order by xm.descripcion
/*--------------------------------------------*/
/*ejercicios de claser*/
/*1. */
select distinct xm.descripcion
from paralelo xp join materia xm on xm.sigla = xp.sigla
join docente xd on xd.iddoc = xp.iddoc
where to_char (sysdate,'YYYY') - to_char(fecnaci,'yyyy') > 60
order by xm.descripcion

/*1.1*/
select distinct xm.descripcion
from materia xm join (select xp.sigla
from paralelo xp join docente xd on xd.iddoc = xp.iddoc
where to_char (sysdate,'YYYY') - to_char(fecnaci,'yyyy') > 60) 
tmp on tmp.sigla = xm.sigla
order by xm.descripcion


/*2*//*docente,materia, paralelo*/

select xd.paterno, xd.materno, xd.nombre
from materia xm join paralelo xp on xm.sigla = xp.sigla 
join docente xd on xd.iddoc = xp.iddoc
where xd.sexo like 'MASCULINO' and (xm.semestre = 1 or xm.semestre = 3 or xm.semestre = 6)
order by paterno, materno, nombre




/*2.1*/
select distinct xd.paterno, xd.materno, xd.nombre
from docente xd join (select iddoc
                      from materia xm join paralelo xp on xm.sigla = xp.sigla
                      where xm.semestre =1 or xm.semestre = 3 or xm.semestre = 6)
tmp on tmp.iddoc = xd.iddoc
where xd.sexo like 'MASCULINO'
order by paterno, materno, nombre

/*33. Desplegar los alumnos que están inscritos en 
materias del quinto semestre en el paralelo ‘B’.*/
select xe.apellido, xe.nombre, xm.sigla, xi.idparalelo
from estudiante xe join inscrito xi on xe.idestu = xi.idestu
join materia xm on xm.sigla = xi.sigla
where xm.semestre = 5 and xi.idparalelo like 'B'
order by apellido

/*4. Desplegar los apellidos, nombres, sigla, descripción
 y las tres notas de las estudiantes mujeres con al menos
  una nota (Nota1, Nota2, Nota3) inferior a 3.*/
select distinct xe.apellido, xe.nombre, xi.sigla,xm.descripcion, xi.nota1, xi.nota3, xi.nota3
from inscrito xi join estudiante xe on xi.idestu = xe.idestu
join materia xm on xi.sigla = xm.sigla
where xe.sexo like 'FEMENINO' and (xi.nota1 < 3 or xi.nota2  < 3 or xi.nota3 < 3)
order by apellido







/*como calcular la edad*/
select to_char (sysdate,'YYYY') - to_char(fecnaci,'yyyy')
from estudiante
where to_char (sysdate,'YYYY') - to_char(fecnaci,'yyyy') > 30

/*4*/
select xi.idstu, xi.sigla
from inscrito xi 
where xi.nota1 < 3 or xi.nota2 < 3 or xi.nota3 <3 

/*----------------------------------------------------------------------------------------------*/
/*1.  Listar alfabéticamente a las estudiantes mujeres
 menores de 35 años inscritas en materias de sexto semestre o 
 superior.*/
 select xe.apellido, xe.nombre

 from estudiante xe join inscrito xi on xe.idestu = xi.idestu
 join materia xm on xi.sigla = xm.sigla

 where xe.sexo like 'FEMENINO' 
            and to_char (sysdate,'YYYY') - to_char(fecnaci,'yyyy') < 35 
            and xm.semestre >= 6
 order by apellido

 /*2. Listar los estudiantes inscritos en las
  asignaturas de los coordinadores de 
 cuarto semestre en adelante con carga docente inferior a 32 horas.*/
 /*(estudiante, inscrito, docente, materia)*/

 select distinct xe.apellido, xe.nombre
 
 from estudiante xe join inscrito xi on xe.idestu = xi.idestu
                    join materia xm on xi.sigla = xm.sigla 
                    join docente xd on xd.iddoc = xm.iddoc_cordi
where xm.semestre >= 4 and xd.cargah <= 32
order by apellido

 /*doncente cordinadores*/
 select xd.*
 from docente xd join paralelo xp on xd.iddoc = xp.iddoc_cordi

/*3.  Desplegar las materias con paralelos
 que pasan clases en aulas de tipo laboratorio 
 con capacidad superior a 60 estudiantes.*/

 select xm.sigla, xm.descripcion
 from materia xm join paralelo xp on xm.sigla = xp.sigla
 join aula xa on xa.idaula = xp.idaula
 where xa.capacidad > 60 and xa.tipo like 'LABORATORIO'

 /*4. Desplegar los docentes que coordinan materias 
 del 1er y 2do semestre y que, además dictan estas materias.*/

  select xd.paterno, xd.materno ,xd.nombre ,xm.sigla
 from docente xd join materia xm on xd.iddoc = xm.iddoc_cordi
 join paralelo xp on xm.sigla = xp.sigla
 where (xm.semestre = 1 or xm.semestre = 2)

 /*=========================FUNCIONES DE AGRUPACION===========================================*/


/*Desplegar la cantidad de inscritos
 por materia. Desplegar ordenado por semestre y sigla*/
select xi.sigla,count(*)
from inscrito xi
group by xi.sigla 
/*temporales*/
select xm.semestre, xm.sigla, tmp.sigla,xm.descripcion, tmp.nroalumnos
from materia xm join (select xi.sigla,count(*) nroalumnos
                        from inscrito xi
                        group by xi.sigla)
tmp on xm.sigla = tmp.sigla

where tmp.nroalumnos > 10

order by xm.semestre, xm.sigla

/*sin temporales*/
select xm.semestre, xi.sigla,xm.descripcion, count(*) nroalumnos
from inscrito xi join materia xm on xi.sigla = xm.sigla
group by xm.semestre, xi.sigla, xm.descripcion

having count(*) > 10

order by  xm.semestre, xi.sigla,xm.descripcion

/*Desplegar la cantidad de horas dictadas por docente. 
Horas dictas se entiende como la sumatoria de todas las horas 
por materia que dicta un docente. Desplegar
ordenado por apellido paterno */
/*sin temporales*/
select xd.paterno, xd.materno, xd.nombre,xd.cargah,sum(xp.horas) nrohoras
from docente xd join paralelo xp on xd.iddoc = xp.iddoc 
group by xd.paterno, xd.materno, xd.nombre,xd.cargah
order by xd.paterno


/*3. Desplegar los alumnos que tienen más de
 3 materias inscritas. Desplegar ordenado por apellido paterno */


select xi.idestu,xe.apellido, xe.nombre, count(*) nromaterias
from inscrito xi  join estudiante xe on xi.idestu = xe.idestu
group by xi.idestu,xe.apellido, xe.nombre
having count(*)>3
order by xe.apellido
/*==========================EJERCICIO 5=======================*/
/*1*/

select xe.apellido, xe.nombre, sum(xm.credito) 
from estudiante xe join inscrito xi on xe.idestu = xi.idestu
join materia xm on xm.sigla = xi.sigla
group by xe.apellido, xe.nombre
having sum(xm.credito) > 20
order by xe.apellido

/*2 desplegar el estudiante o estudiantes de inf 111 
del paralelo b que obtuvieron la maxima nota final.
la nota final es la suma de las 3 notas (nota1+nota2+nota3)*/
SELECT xe.apellido, xe.nombre, (xi.nota1 + xi.nota2 + xi.nota3) notafinal
FROM estudiante xe JOIN inscrito xi ON xe.idestu = xi.idestu
WHERE xi.sigla like 'INF111'
  AND xi.idparalelo like 'B'
  AND (xi.nota1 + xi.nota2 + xi.nota3) =
      (SELECT MAX(nota1 + nota2 + nota3)
       FROM inscrito
       WHERE sigla like 'INF111'
         AND idparalelo like 'B')


select max(xi2.nota1+xi2.nota2+xi2.nota3)
from inscrito xi2 join paralelo xp2 on xi2.sigla = xp2.sigla
where xi2.sigla like 'INF111' and xp2.idparalelo = 'B'


/*==============ejercicios repaso COUNT===============*/
/*Desplegar la cantidad total de estudiantes
 y la cantidad de nacionalidades distintas.*/
 select xe.nacionalidad, count(xe.idestu) cantEstudiantes
 from estudiante xe
 group by xe.nacionalidad

/*Desplegar la cantidad de paralelos
 que tiene cada materia (sigla y cantidad).*/
 select xm.sigla, count(xp.idparalelo) cantidad
 from materia xm join paralelo xp on xm.sigla = xp.sigla
 group by xm.sigla

/*Desplegar, por materia y paralelo, la cantidad de estudiantes inscritos.
 Mostrar solo los grupos con más de 5 inscritos, de mayor a menor.*/
 select xm.descripcion, idparalelo, count(*)
 from materia xm join paralelo xp on xm.sigla = xp.sigla
                  join inscrito xi on xp.idparalelo = xi.idparalelo
 group by xm.descripcion, idparalelo
 having count(*)>30
 order by count(*)
 /*Desplegar el apellido y nombre de cada 
 estudiante junto con la cantidad de materias en las
  que está inscrito. Mostrar solo los que tienen 4 materias o más.*/
  select xe.apellido, xe.nombre, count(*)
  from inscrito xi join estudiante xe on xi.idestu = xe.idestu 
  group by xe.apellido, xe.nombre
  having count(*)>4
  /*Desplegar la sigla y descripción de la materia (o materias) 
  con la mayor cantidad de estudiantes inscritos.*/
  select xm.sigla, xm.descripcion, count(*) estudiantes
  FROM inscrito xi join materia xm on xi.sigla = xm.sigla
  order by xm.sigla, xm.descripcion
  /*deberia de hacer con tablas temporales?
  este salca de cada sigla la catidad de estudiantes*/
  select xi.sigla, count(*) 
  from inscrito xi
  group by xi.sigla
  /*pero ahora como los uno*/

  /*Desplegar el nombre completo de cada docente 
  y la cantidad de estudiantes que tiene inscritos
   en sus paralelos. Mostrar solo los docentes 
   con más de 10 estudiantes.*/
  select xd.paterno, xd.materno, xd.nombre
  from paralelo xp join docente xd on xp.iddoc = xd.iddoc
  join inscrito xi on xi.idparalelo = xp.idparalelo
/*1. desplegar los doncentes que no dictan materias y no son coordinadores
(6 tuplas)*/
/*coordinadores*/
select mx.iddoc_cordi
from materia xm 
/*los que no dictan materia*/
select iddoc
from paralelo

select iddoc
from docente
where iddoc not in (select xm.iddoc_cordi
from materia xm )
and iddoc not in (select iddoc
from paralelo)

/*2. desplegar los docentes que imparten
 las asignaturas exclusivamente enlos semestres
1 al 3 (5 tuplas)*/

/*docentes que dictan materias del 1 al 3*/
select xp.iddoc, xm.semestre
from paralelo xp join materia xm on xp.sigla = xm.sigla
where xm.semestre <= 3

select xp.iddoc, xm.semestre
from paralelo xp join materia xm on xp.sigla = xm.sigla
where xm.semestre >3

select paterno
from docente xd
where iddoc in (select xp.iddoc
from paralelo xp join materia xm on xp.sigla = xm.sigla
where xm.semestre <= 3)
and iddoc not in (select xp.iddoc
from paralelo xp join materia xm on xp.sigla = xm.sigla
where xm.semestre >3)

/*3. desplegar las estudiantes cuyos 
apellidos no contienen las vocales A/a
ni O/o*/
select xe.apellido, xe.nombre
from estudiante xe
where xe.apellido not in(select xe1.apellido, xe1.nombre
                        from estudiante xe1
                        where  (xe1.apellido like 'A%'and xe1.apellido like 'a%')
                        or (xe1.apellido like 'O%' and xe1.apellido like 'o%'))
order by xe.apellido
 
select xe.apellido, xe.nombre
from estudiante xe
where xe.apellido not in('A','O')
 and xe.apellido not in(select xe1.apellido
                        from estudiante xe1
                        where  xe1.apellido like '%a' and xe1.apellido like '%o')

 /* deplegar las materias que dictan los 
 docentes coordinadores de materia */
select xm.iddoc_cordi
from materia xm

select distinct xp.sigla
from paralelo xp join (select xm.iddoc_cordi
from materia xm) tmp on xp.iddoc = tmp.iddoc_cordi

select distinct xp.sigla
from paralelo xp join materia xm on xp.iddoc = xm.iddoc_cordi