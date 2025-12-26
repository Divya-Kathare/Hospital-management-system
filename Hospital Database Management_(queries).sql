USE hospital_db;

# 1. Write a query in SQL to obtain the name of the physicians with department who are yet to be affiliated
select p.name, p.position from physician p
left join affiliated_with a
on p.employeeid = a.physician
where a.physician is null;

# 2. Write a query in SQL to obtain the name of the patients with their physicians by whom they got their preliminary treatment
select distinct pa.name as patient_name, ph.name as physician_name
from appointment a
join patient pa on a.patient = pa.ssn
join physician ph on a.physician = ph.employeeid
where a.prepnurse is not null;

# 3. Write a query in SQL to find the name of the patients and the number of physicians they have taken appointment
select pa.name as patient_name,
       count(distinct a.physician) as physician_count
from appointment a
join patient pa on a.patient = pa.ssn
group by pa.name;

# 4. Write a query in SQL to count number of unique patients who got an appointment for examination room C
select count(distinct patient) as total_patients
from appointment
where examinationroom = 'c';

# 5. Write a query in SQL to find the name of the patients and the number of the room where they have to go for their treatment
select pa.name as patient_name,
       count(distinct examinationroom) as room_count
from appointment a
join patient pa on a.patient = pa.ssn
group by pa.name;

# 6. Write a query in SQL to find the name of the nurses and the room scheduled, where they will assist the physicians.
select distinct n.name as nurse_name,
       a.examinationroom
from appointment a
join nurse n on a.prepnurse = n.employeeid;

# 7. Write a query in SQL to find the name of the patients who taken the appointment on the 25th of April at 10 am, and also display their physician, assisting nurses and room no.
select pa.name as patient_name,
       ph.name as physician_name,
       n.name as nurse_name,
       a.examinationroom
from appointment a
join patient pa on a.patient = pa.ssn
join physician ph on a.physician = ph.employeeid
left join nurse n on a.prepnurse = n.employeeid
where a.start_dt = '25/4/2008';

# 8. Write a query in SQL to find the name of patients and their physicians who does not require any assistance of a nurse
select pa.name as patient_name,
       ph.name as physician_name
from appointment a
join patient pa on a.patient = pa.ssn
join physician ph on a.physician = ph.employeeid
where a.prepnurse is null;

# 9. Write a query in SQL to find the name of the patients, their treating physicians and medication
select pa.name as patient_name,
       ph.name as physician_name,
       m.name as medication_name
from prescribes pr
join patient pa on pr.patient = pa.ssn
join physician ph on pr.physician = ph.employeeid
join medication m on pr.medication = m.code;

# 10. Write a query in SQL to find the name of the patients who taken an advanced appointment, and also display their physicians and medication
select pa.name as patient_name,
       ph.name as physician_name,
       m.name as medication_name
from prescribes pr
join patient pa on pr.patient = pa.ssn
join physician ph on pr.physician = ph.employeeid
join medication m on pr.medication = m.code
where pr.appointment is null;

# 11. Write a query in SQL to count the number of available rooms for each block in each floor
select blockfloor,
       blockcode,
       count(*) as available_rooms
from room
where unavailable = 'f'
group by blockfloor, blockcode;

# 12. Write a query in SQL to find out the floor where the minimum no of rooms are available
select blockfloor
from room
where unavailable = 'f'
group by blockfloor
order by count(*) asc
limit 1;

# 13. Write a query in SQL to obtain the name of the patients, their block, floor, and room number where they are admitted
select pa.name as patient_name,
       r.blockfloor,
       r.blockcode,
       r.roomnumber
from stay s
join patient pa on s.patient = pa.ssn
join room r on s.roomnumber = r.roomnumber;

# 14. Write a query in SQL to obtain the name and position of all physicians who completed a medical procedure with certification after the date of expiration of their certificate.
select distinct p.name, p.position
from undergoes u
join trained_in t
on u.physicianassist = t.physician
and u.procedure_id = t.treatment
join physician p on p.employeeid = u.physicianassist
where str_to_date(u.date,'%d/%m/%Y')
      > str_to_date(t.certificationexpires,'%d/%m/%Y');

# 15. Write a query in SQL to obtain the name of all those physicians who completed a medical procedure with certification after the date of expiration of their certificate, their
 # position, procedure they have done, date of procedure, name of the patient on which the
  # procedure had been applied and the date when the certification expired.
select p.name as physician_name,
       p.position,
       pr.name as procedure_name,
       u.date as procedure_date,
       pa.name as patient_name,
       t.certificationexpires
from undergoes u
join trained_in t
on u.physicianassist = t.physician
and u.procedure_id = t.treatment
join physician p on p.employeeid = u.physicianassist
join procedures pr on pr.code = u.procedure_id
join patient pa on pa.ssn = u.patient
where str_to_date(u.date,'%d/%m/%Y')
      > str_to_date(t.certificationexpires,'%d/%m/%Y');






 