USE RegionalAirline;
GO
--1
select d.DeptID ,DeptName ,MgrEmpID,FName
from dbo.Department d join dbo.Employee e
on e.EmpID=d.MgrEmpID;
--2
select c.*,e.FName
from dbo.CrewFamilyMember c join dbo.Employee e
on c.EmpID=e.EmpID;
--4
select FlightNo,FlightName,Destination
from dbo.Flight
where Destination in ('Cairo' ,'Hurghada')
--5
select * 
from dbo.Flight
where FlightName like 'S%'
--6
select * from dbo.Employee
where DeptID=20
and EmpID in (
select EmpID
from dbo.FlightAssignment
where HoursPerWeek>=10
and FlightNo in (
select FlightNo
from dbo.Flight
where FlightName='Oasis Route'
))
--7
select e.Fname 
from dbo.Employee e join dbo.Employee b
on b.SuperEmpID =e.EmpID
where e.EmpID=101001

select Fname  
from dbo.Employee 
where SuperEmpID=101001;

--9
select Fname ,FlightName
from dbo.Employee e 
join FlightAssignment f
on f.EmpID =e.EmpID  
join dbo.Flight c
on  c.FlightNo=f.FlightNo
order by FlightName asc
--10
select * from dbo.Department
where MgrEmpID =
(
select min (MgrEmpID)
from dbo.Department
)

select * from dbo.Department
where MgrEmpID <= all
(select MgrEmpID
from dbo.Department
)
--12
select Lname
from dbo.Employee e
where not exists (
select 1
from dbo.CrewFamilyMember c
where c.EmpID=e.EmpID
)

--part B 

SELECT fa.EmpID, fa.FlightNo, e.DeptID 
FROM FlightAssignment AS fa 
INNER JOIN Employee AS e 
ON fa.EmpID = e.EmpID 
INNER JOIN Flight AS f 
ON fa.FlightNo = f.FlightNo; 