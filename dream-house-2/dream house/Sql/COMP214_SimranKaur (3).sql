--Staff Hiring/ Terminating/Update/Info Screen

--Task 1 - 1 (Hiring a new staff member through DH_STAFF
CREATE OR REPLACE PROCEDURE staff_hire_sp (
  p_staffno IN VARCHAR2,
  p_first_name IN VARCHAR2,
  p_last_name IN VARCHAR2,
  p_position IN VARCHAR2,
  p_sex IN VARCHAR,
  p_dob IN DATE,
  p_salary IN NUMBER,
  p_branchno IN VARCHAR2,
  p_telephone IN VARCHAR2,
  p_mobile IN VARCHAR2,
  p_email IN VARCHAR2  
)
IS
BEGIN
    INSERT INTO DH_staff (Staffno, Fname, Lname, Position, Sex, DOB, Salary, BranchNo, Telephone, Mobile, Email)
    VALUES (p_staffno, p_first_name, p_last_name, p_position, p_sex,p_dob, p_salary, p_branchno, p_telephone, p_mobile, p_email);
   
    COMMIT;
END;
/  


--- Testing 
BEGIN
  staff_hire_sp('S02', 'Sim', 'Kaur', 'Manager', 'F', TO_DATE('1995-09-16', 'YYYY-MM-DD'), 65000, 'B002', '4165551234', '6475559876', 'simran@centennial.com');
END;

SELECT * FROM DH_staff;




----------------------------------------------------------------------------------------------------------------------------------------------------------------------------




--- Task 1-3 (Updating salary, phone number & email for a staff member)
CREATE OR REPLACE PROCEDURE update_staff_details (
   p_staffno IN VARCHAR2,
   p_new_salary IN NUMBER,
   p_new_phone_number IN VARCHAR2,
   p_new_email IN VARCHAR2
   
) 
AS
BEGIN 
  UPDATE DH_Staff 
  SET 
     SALARY = p_new_salary,
     TELEPHONE = p_new_phone_number,
     Email = p_new_email
     
   WHERE Staffno = p_staffno;
   
   COMMIT;
   
END;
/

---Testing 
BEGIN 
   update_staff_details ( 'S101', 750000 , '4167', 'skaur@centennial.com');
END;

SELECT * FROM DH_staff;




--------------------------------------------------------------------------------------------------------------------------------------------------------------





------ Task 2 -1  (Show the full addess of a branch)
CREATE OR REPLACE FUNCTION get_branch_Address ( 
    p_branchno IN VARCHAR2

) RETURN VARCHAR2
AS 
   address VARCHAR(200);
   
   BEGIN 
     SELECT street || ' , ' || city
     INTO address
     FROM DH_Branch
     WHERE branchno = p_branchno;
     
     RETURN address;
 END;
 /
 


---- Testing 
BEGIN
  DBMS_OUTPUT.PUT_LINE(get_branch_Address('S01'));
END;
/


---------------------------------------------------------------------------------------------------------------------------------------------------------------------




------ Task 2 -2 (Updating branch address)
CREATE OR REPLACE PROCEDURE update_branch_Address (
  p_branchno IN VARCHAR2,
  p_street IN VARCHAR2,
  p_city IN VARCHAR2
  
)
AS
BEGIN 
   UPDATE DH_Branch
   SET 
       street = p_street,
       city = p_city
       WHERE BranchNo = p_branchno;
       
       COMMIT;
END;
/

  
---- Testing 
BEGIN 
   update_branch_Address('B002', '15 Ford Ave', 'Toronto');
END; 

SELECT * FROM DH_staff;
SELECT * FROM DH_Branch;
SELECT * FROM DH_Branch WHERE branchno = 'B002';





-------------------------------------------------------------------------------------------------------------------------------------------------------------------------





----- Task 2 - 3 (Adding a new branch)
CREATE OR REPLACE PROCEDURE new_branch (
   p_branchno IN VARCHAR2,
   p_street IN VARCHAR2,
   p_city IN VARCHAR2,
   p_postcode IN VARCHAR2
) 
AS
BEGIN 
  INSERT INTO DH_Branch (Branchno, Street, City, Postcode)
  VALUES (p_branchno, p_street, p_city , p_postcode);
  
  COMMIT;
END;
/



-- Testing 
SELECT * FROM DH_Branch;
BEGIN 
     new_branch ('B008', '38 Bay Ave' , 'North York', 'M1V 2X1');
END;
/

SELECT * FROM DH_Branch WHERE branchno = 'B008';





------------------------------------------------------------------------------------------------------------------------------------------------------------------------------






---- TASK 3 - 1 (Registering a new client)
CREATE OR REPLACE PROCEDURE register_new_client (
   p_clientno IN VARCHAR2,
   p_fname IN VARCHAR2,
   p_lname IN VARCHAR2,
   p_telno IN VARCHAR2,
   p_street IN VARCHAR2,
   p_city IN VARCHAR2,
   p_email IN VARCHAR2,
   p_preftype IN VARCHAR2,
   p_maxrent IN NUMBER   
) 
AS
BEGIN
   INSERT INTO DH_Client (Clientno, fname, lname, telno, street, city, email, preftype, maxrent)
   VALUES (p_clientno, p_fname, p_lname, p_telno, p_street, p_city, p_email, p_preftype, p_maxrent);
   
   COMMIT;
END;
/
   


-- Testing
BEGIN 
   register_new_client ( 'C001', 'Tom', 'Ford', '234 5555', '44 Marylake Dr', 'Scarborough','tomford@gmail.com', 'House', 800);
END;
/
SELECT * FROM DH_Client WHERE clientno = 'C001';




-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------




----- TASK 3 - 2  (Updating existing client details)
CREATE OR REPLACE PROCEDURE update_clients_details (
   p_clientno_new IN VARCHAR,
   p_fname_new IN VARCHAR2,
   p_lname_new IN VARCHAR2,
   p_telno_new IN VARCHAR2,
   p_street_new IN VARCHAR2,
   p_city_new IN VARCHAR2,
   p_email_new IN VARCHAR2,
   p_preftype_new IN VARCHAR2,
   p_maxrent_new IN NUMBER
) 
AS
BEGIN

   UPDATE DH_Client
    SET  
      fname = p_fname_new,
      lname = p_lname_new,
      telno = p_telno_new,
      street = p_street_new,
      city = p_city_new,
      email = p_email_new,
      preftype = p_preftype_new,
      maxrent = p_maxrent_new
      WHERE clientno = p_clientno_new;
   COMMIT;
END;
/


---- Testing 
BEGIN
   update_clients_details('C001', 'Tommy', 'Ford', '243 5555', '20 King St','Brampton', 'tommyford@homes.ca', 'House', 1000);
END;
/

SELECT * FROM DH_Client WHERE clientno = 'C001';