--1.Crea el esquema de la BBDD

--2. Muestra los nombres de todas las películas con una clasificación por
edades de ‘R’.
select *
from "film";

-- 3. Encuentra los nombres de los actores que tengan un “actor_id” entre 30 y 40.
select "actor_id", "first_name","last_name"
from "actor"
where "actor_id" BETWEEN 30 AND 40;

--4. Obtén las películas cuyo idioma coincide con el idioma original.
select *
from "film";--nose como hacerlo ya que los origunal_language_id vienen como NULL, no dispongo de datos.


--5. Ordena las películas por duración de forma ascendente.
select "title"
from "film"
order by rental_duration;

--6. Encuentra el nombre y apellido de los actores que tengan ‘Allen’ en su apellido
select "first_name", "last_name"
from"actor"
where "last_name"='ALLEN';

/*7. Encuentra la cantidad total de películas en cada clasificación de la tabla
“film” y muestra la clasificación junto con el recuento.*/
select count (f."film_id"), c."name"
from "film" f
	inner join "film_category" fc
on f."film_id"=fc."film_id"
	inner join "category" c
on fc."category_id"=c."category_id"
group by c."name";

/*8. Encuentra el título de todas las películas que son ‘PG-13’ o tienen una
duración mayor a 3 horas en la tabla film.*/
select "title", "rating", "rental_duration"
from "film"
where "rating"='PG-13' or "rental_duration">3 ;

--9. Encuentra la variabilidad de lo que costaría reemplazar las películas.
select stddev("replacement_cost")
from "film";

--10. Encuentra la mayor y menor duración de una película de nuestra BBDD.
select "title", "rental_duration"
from "film"
where "rental_duration" in (
select MAX("rental_duration")
from "film")
union 
select "title","rental_duration"
from "film"
where "rental_duration" in (
select MIN("rental_duration")
from "film")
order by "rental_duration";
								
--11. Encuentra lo que costó el antepenúltimo alquiler ordenado por día.
select "rental_id", "amount", "payment_date"
from payment p
order by "payment_date" desc
offset 1
limit 1;

/*12. Encuentra el título de las películas en la tabla “film” que no sean ni ‘NC-
17’ ni ‘G’ en cuanto a su clasificación*/
select "title"
from "film"
where "rating" not in (--uso una subconsulta donde aparezcan las que son NC-17 Y G para luego excluirlas
select rating
from "film" f
where "rating" in ('NC-17', 'G'));

/*--13. Encuentra el promedio de duración de las películas para cada
clasificación de la tabla film y muestra la clasificación junto con el
promedio de duración.*/
select round(AVG ("rental_duration"),2) as "promedio_duracion", "rating"
from "film"
group by "rating";

/*14 Encuentra el título de todas las películas que tengan una duración mayor
a 180 minutos.*/
select "title"
from "film" where "rental_duration">3;--tres horas es equivalente a 180 minutos

--15 ¿Cuánto dinero ha generado en total la empresa?

select round(sum("amount"),2) as "dinero_total"
from "payment";

--16. Muestra los 10 clientes con mayor valor de id.
select "customer_id"
from "customer"
limit 19;

/*--17. Encuentra el nombre y apellido de los actores que aparecen en la
película con título ‘Egg Igby’*/
select concat(a."first_name", ' ', a."last_name") as nombre_apellido
from "film" f
	inner join "film_actor" fa
on f."film_id"= fa."film_id"
	inner join "actor" a
on  fa."actor_id" = a."actor_id"
where f."title"='EGG IGBY';

--18. Selecciona todos los nombres de las películas únicos.

select distinct ("title")
from "film";

/*--19. Encuentra el título de las películas que son comedias y tienen una
duración mayor a 180 minutos en la tabla “film”.*/

select f."title", c."name", f."rental_duration"
from "film" f
	inner join "film_category" fc
on f."film_id"=fc."film_id"
	inner join "category" c
on fc."category_id"=c."category_id"
where c."name"='Comedy' and f."rental_duration">3--3 horas equivale a 189 minutos.

/*20.Encuentra las categorías de películas que tienen un promedio de
duración superior a 110 minutos y muestra el nombre de la categoría
junto con el promedio de duración*/
select f."title", c."name" as "Category_Name", AVG(f."rental_duration") as "Promedio_duracion"
from "film" f
	inner join "film_category" fc
on f."film_id"=fc."film_id"
	inner join "category" c
on fc."category_id"=c."category_id"
group by f."title", c."name"
having AVG(f."rental_duration")>=2;

--21. ¿Cuál es la media de duración del alquiler de las películas?
 select AVG ("rental_duration") as "Duracion_Media"
 from "film";
	
/*22. Crea una columna con el nombre y apellidos de todos los actores y
actrices*/
select concat("first_name", ' ',"last_name") as "Nombre_y_Apellido"
from "actor";

/*23. Números de alquiler por día, ordenados por cantidad de alquiler de
forma descendente*/
select count ("rental_id") as numero_alquileres, date("rental_date")
from "rental"
group by date("rental_date")
order by count ("rental_id") desc

/*24. Encuentra las películas con una duración superior al promedio*/
select "title"
from "film"
where "rental_duration"> (
select AVG("rental_duration") as Promedio_Duracion
from "film");

--25. Averigua el número de alquileres registrados por mes.
select TO_CHAR("rental_date", 'yyyy-MM') as anio_mes 
from "rental";

-- 26. Encuentra el promedio, la desviación estándar y varianza del total pagado.
select AVG("replacement_cost") as promedio, stddev("replacement_cost") as desviacion_tipica, variance("replacement_cost") as varianza
from "film";

--27 ¿Qué películas se alquilan por encima del precio medio?
select "title" 
from "film"
where "replacement_cost">
(
select AVG ("replacement_cost")
from "film");

--28. Muestra el id de los actores que hayan participado en más de 40 películas.
select count ("film_id") as numero_peliculas, "actor_id"
from "film_actor"
group by "actor_id"
having count("film_id")>40;

/*29. Obtener todas las películas y, si están disponibles en el inventario,
mostrar la cantidad disponible*/
select "film_id", count("inventory_id") as Inventario_Disponible
from "inventory"
group by "film_id"
order by "film_id";

--30. Obtener los actores y el número de películas en las que ha actuado.
select "actor_id", count ("film_id") as Nuimero_de_Peliculas
from "film_actor"
group by "actor_id"
order by "actor_id";


--31. Obtener todas las películas y mostrar los actores que han actuado en ellas, incluso si algunas películas no tienen actores asociados.
select f."title", concat(a."first_name",' ',a."last_name") as Actores
from "film" f
left join "film_actor" fa
on f."film_id"=fa."film_id"
left join "actor" a
on fa."actor_id"=a."actor_id"
order by f."film_id";


/*32.Obtener todos los actores y mostrar las películas en las que han
actuado, incluso si algunos actores no han actuado en ninguna película.*/
select concat(a."first_name", ' ', a."last_name") as Nombre_Completo_Actores, f."title"
from "actor" a
	left join "film_actor" fa
on a."actor_id"=fa."actor_id"
	left join "film" f
on fa."film_id"=f."film_id";

/*33. Obtener todas las películas que tenemos y todos los registros de
alquiler.*/
select f."title", r."rental_id" 
from "film" f
	full join "inventory" i
on f."film_id"= i."film_id"
	full join "rental" r
on i."inventory_id"=r."inventory_id";

--. 34. Encuentra los 5 clientes que más dinero se hayan gastado con nosotros.
select concat ("first_name", ' ', "last_name")
from "customer"
where "customer_id" in (
select "customer_id"
from "payment"
group by "customer_id"
order by sum ("amount")
limit 5);

--35. Selecciona todos los actores cuyo primer nombre es 'Johnny'.
select *
from "actor"
where "first_name"='JOHNNY';

-- 36. Renombra la columna “first_name” como Nombre y “last_name” como Apellido.

select "first_name" as Nombre, "last_name" as Apellido
from "actor"
where "first_name"='JOHNNY';

--37. Encuentra el ID del actor más bajo y más alto en la tabla actor.
select MIN ("actor_id") as Id_minimo, MAX("actor_id") Id_maximo
from "actor";

--38. Cuenta cuántos actores hay en la tabla “actor”.
select count ("actor_id") as Numero_de_actores
from "actor";

--39. Selecciona todos los actores y ordénalos por apellido en orden ascendente.
select "first_name","last_name"
from "actor"
order by "last_name" ASC;

--40.Selecciona las primeras 5 películas de la tabla “film”.
select *
from "film"
order by "film_id"
limit 5;

/*41. Agrupa los actores por su nombre y cuenta cuántos actores tienen el
mismo nombre. ¿Cuál es el nombre más repetido?*/
select "first_name", count ("actor_id") as Numero_de_actores
from "actor"
group by "first_name";

--42. Encuentra todos los alquileres y los nombres de los clientes que los realizaron.
select r."rental_id", concat(c."first_name", ' ', c."last_name") as Cliente
from "rental" r
left join "customer" c
on r."customer_id"=c."customer_id";

/*43. Muestra todos los clientes y sus alquileres si existen, incluyendo
aquellos que no tienen alquileres.*/
select c."first_name", c."last_name", r."rental_id"
from "customer" c
left join "rental" r
on c."customer_id"=r."customer_id"
order by c."customer_id";

/*44.Realiza un CROSS JOIN entre las tablas film y category. ¿Aporta valor
esta consulta? ¿Por qué? Deja después de la consulta la contestación*/
select * 
from "film" f
cross join "film_category" fc 
cross join "category" c; /*No tiene sentido porque los CROSS JOIN sirven para obtener el producto cartesiano, 
estariamos combinando todas los id de las peliculas con las diferentes categorias, cuando realmente una pelicula 
solo puede tener una categoria, seria una relacion de una a muchas entre las tablas y no tendria sentido*/

--45. Encuentra los actores que han participado en películas de la categoría 'Action'.
with actores_categorias as (
select a."actor_id", a."first_name" as nombre, a."last_name" as apellido, c."name" as categoria
from "actor" a
inner join "film_actor" fa
on a."actor_id"=fa."actor_id"
	inner join "film" f
on fa."film_id"=f."film_id"
	inner join "film_category" fc
on f."film_id"= fc."film_id"
	inner join "category" c
on fc."category_id"=c."category_id")
select concat (nombre,' ', apellido) as nomble_actor
from actores_categorias 
where categoria='Action';

--46. Encuentra todos los actores que no han participado en películas.

	select *
	from "actor"
	where "actor_id" not in (
	select distinct a."actor_id"
from "actor" a
	inner join "film_actor" fa
on a."actor_id"= fa."actor_id"
	inner join "film" f
on fa."film_id"=f."film_id");

--47. Selecciona el nombre de los actores y la cantidad de películas en las que han participado.
select a."actor_id", a."first_name", a."last_name", count(f."film_id")
from "actor" a
	inner join "film_actor" fa
on a."actor_id"=fa."actor_id"
	inner join "film" f
on fa."film_id"=f."film_id"
group by a."actor_id";
	
/*48. Crea una vista llamada “actor_num_peliculas” que muestre los nombres
de los actores y el número de películas en las que han participado.*/
create view actor_num_peliculas as (
select a."actor_id", a."first_name", a."last_name", count(f."film_id")
from "actor" a
	inner join "film_actor" fa
on a."actor_id"=fa."actor_id"
	inner join "film" f
on fa."film_id"=f."film_id"
group by a."actor_id")

--49. Calcula el número total de alquileres realizados por cada cliente.
select c."customer_id", c. "first_name", c."last_name", count ("rental_id")
from "rental" r
inner join "customer" c
on r."customer_id"=c."customer_id"
group by c."customer_id",  c. "first_name", c."last_name";

--50. Calcula la duración total de las películas en la categoría 'Action'.
with duracion_pelicula as (
select f."title" as titulo_pelicula, sum("rental_duration") as total_duracion, c."name" as nombre_categoria
from "film" f
	inner join "film_category" fc
on f."film_id"=fc."film_id"
	inner join "category" c
on fc."category_id"=c."category_id"
group by titulo_pelicula, nombre_categoria)
select *
from duracion_pelicula 
where nombre_categoria='Action';

/*51. Crea una tabla temporal llamada “cliente_rentas_temporal” para
almacenar el total de alquileres por cliente.*/

create temporary table cliente_rentas_temporal as 
select c."customer_id", c. "first_name", c."last_name", count ("rental_id")
from "rental" r
inner join "customer" c
on r."customer_id"=c."customer_id"
group by c."customer_id",  c. "first_name", c."last_name";

select *
from cliente_rentas_temporal;

/*52. Crea una tabla temporal llamada “peliculas_alquiladas” que almacene las
películas que han sido alquiladas al menos 10 veces.*/
create temporary table peliculas_alquiladas as 
select f."title", count (r."rental_id") as "Peliculas_Alquiladas"
from "film" f
join "inventory" i
on f."film_id"=i."film_id"
join "rental" r
on i."inventory_id"=r."inventory_id"
group by "title"
having count (r."rental_id")>10

select *
from peliculas_alquiladas;

/*53. Encuentra el título de las películas que han sido alquiladas por el cliente
con el nombre ‘Tammy Sanders’ y que aún no se han devuelto. Ordena
los resultados alfabéticamente por título de película.*/

with fecha_alquiler_cliente as(
select f."title", concat(c."first_name", ' ', c."last_name") as nombre_cliente, r."return_date", r."last_update"
from "film" f
	join "inventory" i
on f."film_id"=i."film_id"
	join "rental" r
on i."inventory_id"=r."inventory_id"
	join "customer" c
on r."customer_id"=c."customer_id")
select "title", nombre_cliente
from fecha_alquiler_cliente  
where nombre_cliente ='TAMMY SANDERS' and return_date > "last_update"
order by "title";/*para ver si 
se han devuelto o no, he puesto en el where el filtro de que la fecha de devolucion sea
posterior a la última actualizacion y no me sale ninguna con esas caracteristicas*/

/* 54. Encuentra los nombres de los actores que han actuado en al menos una
película que pertenece a la categoría ‘Sci-Fi’. Ordena los resultados
alfabéticamente por apellido.*/
select distinct a.actor_id, a."first_name", a."last_name"
from "actor" a
	join "film_actor" fa
on a."actor_id"=fa."actor_id"
	join "film" f
on fa."film_id"=f."film_id"
	join "film_category" fc
on f."film_id"=fc."film_id"
	join "category" c
on fc."category_id"=c."category_id"
where c."name" = 'Sci-Fi'
order by a."last_name";

/*55. Encuentra el nombre y apellido de los actores que han actuado en
películas que se alquilaron después de que la película ‘Spartacus
Cheaper’ se alquilara por primera vez. Ordena los resultados
alfabéticamente por apellido.*/

 
with peliculas_alquiladas_despues_de_8julio2005 as (
select f."film_id"
from "film" f
	join "inventory" i
on f."film_id"=i."film_id"
	join "rental" r
on i."inventory_id"=r."inventory_id"
where "rental_date" >(
select min (r."rental_date")
from "film" f
join "inventory" i
on f."film_id"=i."film_id"
join "rental" r
on i."inventory_id"=r."inventory_id"
where f."title"='SPARTACUS CHEAPER'))/* con esta CTE he sacado los Ids de las peliculas que se alquilaron despues de que 
la pelicula Spartacus Cheaper se alquilara por primera vez*/
select distinct a."actor_id", a."first_name", a."last_name"
from "actor" a
	join "film_actor" fa
on a."actor_id"=fa."actor_id"
	join "film" f
on fa."film_id"=f."film_id"
where f."film_id" in (
select *
from peliculas_alquiladas_despues_de_8julio2005)
order by a."last_name"


--56. Encuentra el nombre y apellido de los actores que no han actuado en ninguna película de la categoría ‘Music’

select*
from "actor"
where actor_id not in(
select distinct a."actor_id"
from "actor" a
join "film_actor" fa
on a."actor_id"= fa."actor_id"
join "film" f
on fa."film_id"=f."film_id"
join "film_category" fc
on f."film_id"=fc."film_id"
join "category" c
on fc."category_id"=c."category_id"
where fc."category_id"=12)

/* 57. Encuentra el título de todas las películas que fueron alquiladas por más
de 8 días.*/

select f."title", date(r."return_date")-date(r."rental_date") as numero_de_dias
from "film" f
	join "inventory" i
on f."film_id"=i."film_id"
	join "rental" r
on i."inventory_id"=r."inventory_id"
where date(r."return_date")-date(r."rental_date")>8;

/*58. Encuentra el título de todas las películas que son de la misma categoría
que ‘Animation’.*/

select f."title"
from "film" f
 join "film_category" fc
 on f."film_id"=fc."film_id"
 join "category" c
 on fc."category_id"=c."category_id"
 where c."name"= 'Animation';
 
/*59. Encuentra los nombres de las películas que tienen la misma duración
que la película con el título ‘Dancing Fever’. Ordena los resultados
alfabéticamente por título de película.*/

select "title"
from "film"
where "rental_duration"= (
select "rental_duration"
from "film"
where "title"='DANCING FEVER'
)

/*60. Encuentra los nombres de los clientes que han alquilado al menos 7 peliculas distintas. 
Ordena los resultados alfabeticamente*/
select c."first_name", c."last_name", count (distinct i."film_id"), c."customer_id"
from "film" f
inner join "inventory" i
on f."film_id"=i."film_id"
inner join "rental" r
on i."inventory_id"= r."inventory_id"
inner join "customer" c
on r."customer_id"=c."customer_id"
group by c."customer_id"
having count (distinct i."film_id")>7
order by c."last_name", count (distinct i."film_id") ;


/*61. Encuentra la cantidad total de películas alquiladas por categoría y
muestra el nombre de la categoría junto con el recuento de alquileres.*/
with peli_por_categoria as(
select count (distinct f."film_id") as cantidad_peliculas, c."category_id", c."name"
from "category" c
	join "film_category" fc
on c."category_id"=fc."category_id"
	join "film" f
on fc."film_id"=f."film_id"
	join "inventory" i
on f."film_id"=i."film_id"
	join "rental" r
on i."inventory_id"=r."inventory_id"
group by c."category_id", c."name"),
alquiler_por_categoria as (
select  count (r."rental_id") as numero_alquileres, fc."category_id"
from "rental" r
	join "inventory" i
on r."inventory_id"= i."inventory_id"
	join "film" f
on i."film_id"=f."film_id"
	join "film_category" fc
on f."film_id"=fc."film_id"
group by fc."category_id")/*he hecho dos CTEs previamente*/
select cantidad_peliculas, name, numero_alquileres
from peli_por_categoria ppc
inner join alquiler_por_categoria apc
on ppc."category_id"=apc."category_id";

--62.Encuentra el número de películas por categoría estrenadas en 2006.
select count (distinct f."film_id") as numero_peliculas, c."name", f."release_year"
from "film" f
	join "film_category" fc
on f."film_id"=fc."film_id"
	join "category" c
on fc."category_id"=c."category_id"
group by c."name", f."release_year"
having year(release_year)=2006;

--.63. Obtén todas las combinaciones posibles de trabajadores con las tiendas que tenemos.

select s."first_name", s."last_name", st."store_id"
from staff s
cross join store st

/*64. Encuentra la cantidad total de películas alquiladas por cada cliente y
muestra el ID del cliente, su nombre y apellido junto con la cantidad de
películas alquiladas.*/

select count (r."rental_id), c."customer_id", c."first_name", c."last_name"
from "rental" r
join "customer" c
on r."customer_id"= c."customer_id"
group by c."customer_id", c."first_name", c."last_name";

