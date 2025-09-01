use NADRA;
select c.* , b.* from citizen  c join biometric_data b  on c.citizen_id=b.citizen_id;

select c.* , i.* from citizen c  join identity_card  i on c.citizen_id=i.citizen_id join id_card_type ii on i.card_type_id =ii.card_type_id;

select c.* , m.* from citizen c join marriage_record m on c.citizen_id =m.citizen_id;

select c.* , b.* ,vr.* from  citizen c join biometric_data b on c.citizen_id=b.citizen_id join vote v on c.citizen_id=v.citizen_id join vote_registration vr on v.vote_id=vr.vote_id;  

select i.card_type_name ,count(ii.card_id) from id_card_type i join identity_card ii on i.card_type_id=ii.card_type_id group by i.card_type_name;

select c.* from citizen c join identity_card i on c.citizen_id=i.citizen_id where not exists (select 1 from vote v    where c.citizen_id = v.citizen_id);

select c.* ,count(distinct e.institution) from citizen  c join education_record e  on c.citizen_id=e.citizen_id group by c.citizen_id;

select c.name, c.dob, c.gender, c.address, c.phone_number, c.email, count(distinct ic.card_type_id) card_type_count from citizen c join biometric_data b on c.citizen_id = b.citizen_id join identity_card ic on c.citizen_id = ic.citizen_id group by c.citizen_id;

SELECT c.*, b.* FROM citizen c JOIN biometric_data b ON c.citizen_id = b.citizen_id;

SELECT c.*, i.*, ii.card_type_name FROM citizen c JOIN identity_card i ON c.citizen_id = i.citizen_id JOIN id_card_type ii ON i.card_type_id = ii.card_type_id;

SELECT c.*, m.* FROM citizen c JOIN marriage_record m ON c.citizen_id = m.citizen_id;

SELECT c.*, b.*, vr.* FROM citizen c JOIN biometric_data b ON c.citizen_id = b.citizen_id JOIN vote v ON c.citizen_id = v.citizen_id JOIN vote_registration vr ON v.vote_id = vr.vote_id;

SELECT i.card_type_name, COUNT(ii.card_id) FROM id_card_type i JOIN identity_card ii ON i.card_type_id = ii.card_type_id GROUP BY i.card_type_name;

SELECT c.*, COUNT(DISTINCT e.institution) AS institution_count FROM citizen c JOIN education_record e ON c.citizen_id = e.citizen_id GROUP BY c.citizen_id;

SELECT c.name, c.dob, c.gender, c.address, c.phone_number, c.email, COUNT(DISTINCT ic.card_type_id) AS card_type_count FROM citizen c JOIN biometric_data b ON c.citizen_id = b.citizen_id JOIN identity_card ic ON c.citizen_id = ic.citizen_id GROUP BY c.citizen_id;

SELECT c.*, m.spouse_name, m.marriage_date FROM citizen c JOIN marriage_record m ON c.citizen_id = m.citizen_id WHERE m.spouse_age > 30;

SELECT c.*, e.* FROM citizen c JOIN education_record e ON c.citizen_id = e.citizen_id WHERE e.CompletionYear > 2010;

SELECT c.*, b.* FROM citizen c LEFT JOIN biometric_data b ON c.citizen_id = b.citizen_id;

SELECT c.*, m.* FROM citizen c LEFT JOIN marriage_record m ON c.citizen_id = m.citizen_id;

SELECT c.*, vr.* FROM citizen c RIGHT JOIN vote v ON c.citizen_id = v.citizen_id RIGHT JOIN vote_registration vr ON v.vote_id = vr.vote_id;