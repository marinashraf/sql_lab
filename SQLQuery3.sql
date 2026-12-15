USE RegionalAirline;
GO


insert into dbo.Employee
values ( 200100,'marina','ashraf','2004-07-7','sohag','m',5000,100714,30)

insert into dbo.Employee
(EmpID, FName, LName, BDate, [Address],
 Sex, Salary, DeptID)
 values(200200,'lolo','ashraf','2013-2-20','sohag','m',10000,30)

 select * from dbo.Employee
 --where EmpID in(200200,200100)

 insert into dbo.Department
 values(40,'Ground Handling',100305,'1/11/2026')

  insert into dbo.Department
 values(100,'Billing',200200,'2016-04-3')

 update dbo.Employee
 set DeptID=100
 where EmpID=200200;
 
 select * from dbo.Department
 select * from dbo.Employee
 
 update dbo.Department
 set MgrEmpID =200100
 where DeptID = 10

update dbo.Department
 set MgrEmpID =100305
 where DeptID = 40
 update dbo.Department
 set MgrStartDate= '2026-12-15'
 where DeptID=10;

 update dbo.Employee
 set SuperEmpID = 200100
 where EmpID=200200;

 select * from dbo.Department;
 select * from dbo.Employee;

 select * from dbo.CrewFamilyMember
 where EmpID = 100305

 select * from dbo.Department
 where MgrEmpID =100305

 select * from dbo.FlightAssignment
 where EmpID =100305;

 select * from dbo.Employee
 where  SuperEmpID=100305;

  update dbo.Employee
  set SuperEmpID= 100714
  where SuperEmpID= 100305;

  update dbo.Department
  set MgrEmpID=100714
  where DeptID=10;

  select * from dbo.Department
  select * from dbo.Department
  WHERE MgrEmpID = 100305;

  delete from dbo.CrewFamilyMember
  where EmpID=100305;

  select * from dbo.FlightAssignment

  delete from dbo.FlightAssignment
  where EmpID=100305;

  delete from dbo.Employee
  where EmpID=100305;
  select * from dbo.Employee
  select * from dbo.FlightAssignment
  select * from dbo.CrewFamilyMember

  select * from dbo.Employee
  where EmpID=100305;
--
  update dbo.Employee
  set Salary= Salary * 1.15
  where EmpID=200100;

  select * from dbo.Employee
  WHERE EmpID = 200100;


 --10

 select * from dbo.Employee
 select FName ,LName,Salary,DeptID from dbo.Employee

 select FlightName,Origin,Destination,DeptID from  dbo.Flight
 --13
 select FName +' '+ LName As fullname,
  Salary * 12 * 0.08 As ANNUAL_BONUS
 from dbo.Employee;
 --14

 select  EmpID ,FName from dbo.Employee
 where Salary>1500;
 --15
 select  EmpID ,FName from dbo.Employee
 where Salary*12 >18000;
 --16
 select FName ,Salary from dbo.Employee
 where Sex='f';
 --17
 select DeptID ,DeptName from dbo.Department
 where MgrEmpID=100714;
 --18
 select FlightNo,FlightName,Destination from dbo.Flight
 where DeptID=10;
--19 add Alias  f
SELECT FlightName, Origin FROM Flight as f
WHERE f.Destination = 'Aswan';
--20 remove comma after salary
SELECT FName, LName, [Address], Salary FROM Employee 
WHERE Salary > 2000; 




