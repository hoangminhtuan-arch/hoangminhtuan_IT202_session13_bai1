delimiter //

create trigger preventpastappointments
before update on appointments
for each row
begin
    if old.appointment_date < now() then
        signal sqlstate '45000'
        set message_text = 'lỗi: không thể đặt lịch khám vào thời điểm trong quá khứ';
    end if;
end //

delimiter ;

-- cau lenh update tai hien loi 
update appointments
set appointment_date = '2025-01-10 09:00:00'
where appointment_id = 1;

-- drop trigger
drop trigger if exists preventpastappointments;

-- new trigger
delimiter //

create trigger preventpastappointments
before update on appointments
for each row
begin
    if new.appointment_date < now() then
        signal sqlstate '45000'
        set message_text = 'lỗi: không thể đặt lịch khám vào thời điểm trong quá khứ';
    end if;
end //

delimiter ;
