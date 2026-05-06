
use RikkeiClinicDB;

DELIMITER //

CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN
-- Cập nhật trạng thái lịch khám thành "Đã hủy"
UPDATE Appointments
SET status = 'Cancelled'
WHERE appointment_id = p_appointment_id;
END //

DELIMITER ;
	

-- Lỗi logic này ở đây là thứ nhất nếu nhập vào một id không rõ thì nó vẫn cập nhật nhưng thực tế là id nhập vào bị sai , lỗi tiếp theo là các đơn đã được cập nhật hủy rồi những vẫn được cập nhật lại 
-- không có phản hồi đến người dùng 

drop PROCEDURE CancelAppointment;

DELIMITER //

CREATE PROCEDURE CancelAppointment(
	IN p_appointment_id INT,
	OUT message varchar(100)
)
BEGIN
-- Cập nhật trạng thái lịch khám thành "Đã hủy"
	declare v_count int ;
	select count(*) into v_count
    from Appointments
    where appointment_id = p_appointment_id;
    if v_count = 0 then set message = 'Appointments không tồn tại';
    else  
    if exists ( 
		select 1 
        from Appointments
        where appointment_id = p_appointment_id and status = 'Cancelled'
    ) then set message = 'Appointments đã hủy rồi';
    else 
		UPDATE Appointments
		SET status = 'Cancelled'
		WHERE appointment_id = p_appointment_id;
        set message = 'Hủy thành công';
        
	end if;
    
    end if;
END //

DELIMITER ;

set @msg = '';
CALL CancelAppointment (104,@msg);	

select @msg;