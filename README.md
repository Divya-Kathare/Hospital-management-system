🏥 hospital database analytics project (sql)

a data-focused hospital database analytics project built using mysql.
this project demonstrates strong sql skills, relational data modeling, and analytical thinking using a real-world healthcare domain.

it is designed to be portfolio-ready and aligned with data analyst and data scientist role expectations.

📌 project summary

this project showcases my ability to:

design a normalized relational database from a real-world domain

work with complex, multi-table datasets

write analytical sql queries for reporting and insights

handle real-world constraints such as optional relationships

perform compliance and audit-style analysis

translate business questions into structured sql solutions

🧠 business problem

hospitals generate large volumes of structured operational data across patients, staff, rooms, treatments, and certifications.

the challenge is to organize this data efficiently and extract insights that support:

operational efficiency

staff utilization

patient flow analysis

compliance and risk monitoring

this project addresses these challenges using relational modeling and sql analytics.

🎯 objectives

build a clean and normalized hospital database schema

model real-world healthcare workflows using sql

analyze appointments, treatments, and room usage

identify compliance issues related to expired certifications

demonstrate sql proficiency expected in data analyst / data scientist roles

create a professional github portfolio project

🏗️ data model & domain coverage
infrastructure analytics

hospital blocks, floors, and rooms

room availability and utilization

staff analytics

physicians and nurses

department affiliations

nurse scheduling and assistance

patient analytics

appointments and physician consultations

inpatient stays and room allocation

clinical & compliance analytics

procedures and treatment costs

certification validity tracking

medication and prescription analysis

🗂️ core tables

block, room

physician, nurse

department, affiliated_with

patient, appointment, stay

medication, prescribes

procedures, trained_in

on_call, undergoes

the schema uses primary keys, foreign keys, composite keys, and junction tables.

🛠️ sql & analytics skills demonstrated

complex joins (inner join, left join)

aggregation and grouping

distinct counts and metrics

date comparison using str_to_date

handling optional and missing data

compliance and audit logic

analytical problem solving with sql

📊 analytical insights generated

physicians without department affiliation

patient consultation frequency with physicians

room and floor availability patterns

nurse assistance trends in appointments

inpatient distribution across hospital blocks

medication usage per patient

detection of procedures performed after certification expiry

📈 why this project matters (recruiter view)

this project demonstrates:

strong sql fundamentals beyond basic queries

ability to work with complex relational datasets

analytical mindset focused on insights, not just data

domain modeling skills transferable across industries

readiness for real-world analytics environments

📁 project structure
hospital-database-management/
|
├── hospital database management.sql
├── hospital database management_(queries).sql
└── readme.md

▶️ how to run the project

run the following commands in mysql workbench or mysql cli:

source hospital database management.sql;
source hospital database management_(queries).sql;

🛠️ skills highlighted

sql (mysql)

data analysis & reporting

relational database design

healthcare analytics

compliance and audit analysis

analytical thinking

👩‍💻 author

divya kathare
data analyst | sql | data science enthusiast

github: https://github.com/divya-kathare

⭐ support

if you found this project useful, please consider starring the repository.
