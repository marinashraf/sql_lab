use  RegionalAirline
go
--3
select c.*,e.FName
from dbo.CrewFamilyMember c 
inner join dbo.Employee e
on  c.EmpID =e.EmpID 
--8
select e.Fname
from dbo.Employee e
where  e.DeptID=20 and exists
(
select 1
from dbo.FlightAssignment a
inner join dbo.Flight f
on f.FlightNo= a.FlightNo
where a.EmpID= e.EmpID and
a.HoursPerWeek>10
and f.FlightName='Oasis Route'
);

select * from dbo.FlightAssignment
select * from dbo.Flight
select * from dbo.Employee;
--11
select Fname ,FlightName
from dbo.Employee e join dbo.Flight f
on e.DeptID=f.DeptID
order by FlightName ;


--13
select DeptName, MAX(salary)as max_salary,MIN(salary)as min_salary,avg(salary) as avg_salary
from dbo.Department d inner join dbo.Employee e
on d.DeptID=e.DeptID
group by  d.DeptName

select * from dbo.Department
select * from dbo.Employee
--14
select LName 
from dbo.Employee  e
where not exists
(select 1 
from dbo.CrewFamilyMember c
where c.EmpID=e.SuperEmpID
)
select * from dbo.Employee
select * from dbo.CrewFamilyMember

--15
select d.DeptID ,d.DeptName ,count(EmpID) as numOf_Emp
from dbo.Department d inner join dbo.Employee e
on e.DeptID=d.DeptID
group by d.DeptName, d.DeptID 
having avg(salary)<(
select avg(salary)
from dbo.Employee
)

--16
select FName ,LName ,e.DeptID,FlightName 
from dbo.Employee e  join FlightAssignment a
on e.EmpID = a.EmpID
join  Flight f 
on  f.FlightNo=a.FlightNo
order by e.DeptID,LName ,FName

--17

select DeptName,FName,LName,Address,BDate,FlightNo 
from dbo.Employee e join dbo.Department d
on e.SuperEmpID= d.MgrEmpID
join dbo.Flight f
on d.DeptID=f.DeptID
where Destination='Aswan';

select * from dbo.Department
select * from dbo.Employee
select * from dbo.Flight
--correct quary
SELECT d.DeptName, f.Origin, COUNT(f.FlightNo) AS FlightCount 
FROM Department AS d 
INNER JOIN Flight AS f 
ON d.DeptID = f.DeptID 
GROUP BY d.DeptName ,f.Origin




--select d.DeptID ,d.DeptName ,count(EmpID)
--from dbo.Department d inner join dbo.Employee e
--on e.DeptID=d.DeptID
--group by d.DeptName, d.DeptID 

--select * from dbo.Department
--select * from dbo.Employee

--select avg(salary ) as avg_salary, d.DeptName
--from dbo.Department d join dbo.Employee e
--on d.DeptID=e.DeptID
--group by d.DeptName

--select avg(salary ) 
--from  dbo.Employee e

