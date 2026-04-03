-- Avika Gupta
-- A 'Murder' took placce in 'SQL CITY' on 2018-01-15
-- Q1. Who did the Murder?
-- Q2. Who Ordered the Murder? 

select * from crime_scene_report csr 
where "type"='murder'
and "city"='SQL City'
and "date" ='2018-01-15';


-- Security footage shows that there were 2 witnesses. The first witness lives at the last house on "Northwestern Dr".
-- The second witness, named Annabel, lives somewhere on "Franklin Ave".

select * from person 
where address_street_name ='Northwestern Dr' order by address_number asc;

select * from person 
where name like '%Annabel%' and address_street_name ='Franklin Ave';

--14887	Morty Schapiro	118009	4919	Northwestern Dr	111564949
select * from drivers_license dl where id =118009
--Morty : 118009	64	84	blue	white	male	00NU00	Mercedes-Benz	E-Class

--16371	Annabel Miller	490173	103	Franklin Ave	318771143
select * from drivers_license dl where id=490173
-- Annabell : 490173	35	65	green	brown	female	23AM98	Toyota	Yaris

select * from get_fit_now_member gfnm where person_id =16371
 -- Annabell : 90081	16371	Annabel Miller	20160208	gold
  
 select * from facebook_event_checkin fec where person_id =14887
-- Morty : 14887	4719	The Funky Grooves Tour	20180115

select * from facebook_event_checkin fec where person_id =16371
--Annabell : 16371	4719	The Funky Grooves Tour	20180115

select * from get_fit_now_check_in gfnci where membership_id = '90081'
--90081	20180109	1600	1700

select * from interview i where person_id =14887

--14887	
--I heard a gunshot and then saw a man run out. He had a "Get Fit Now Gym" bag. 
--The membership number on the bag started with "48Z". Only gold members have those bags.
--The man got into a car with a plate that included "H42W".

select * from interview i where person_id =16371
--16371	
--I saw the murder happen, and I recognized the killer from my gym when I was working out last week on January the 9th.

select * from get_fit_now_member gfnm where membership_status ='gold'
and id like '48Z%'
--48Z7A	28819	Joe Germuska	20160305	gold
--48Z55	67318	Jeremy Bowers	20160101	gold

select * from drivers_license dl where plate_number like '%H42W%'
--183779	21	65	blue	blonde	female	H42W0X	Toyota	Prius
--423327	30	70	brown	brown	male	0H42W2	Chevrolet	Spark LS
--664760	21	71	black	black	male	4H42WR	Nissan	Altima

select * from person p where license_id =423327
--67318	Jeremy Bowers	423327	530	Washington Pl, Apt 3A	871539279
