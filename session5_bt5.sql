create database session5_bt5_db;

use session5_bt5_db;

-- Trong hệ thống có những khách hàng vừa đăng ký xong, cột total_orders mang trạng thái NULL (chưa được gán số 0). Cấu trúc rẽ nhánh của bạn sẽ xử lý đối tượng này ra sao để họ không bị gán nhãn sai hoặc làm lỗi báo cáo?
-- trong trường hợp này thì ta sẽ sử dụng is null để kiểm tra nếu null thì ta chỉ việc gán lại giá trị 0 cho nó là được 

-- sử dụng case when để có thể rẽ nhánh logic và sau khi and sẽ dùng as để cột này có tên Xep_Hang 

CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    total_orders INT NOT NULL DEFAULT 0 CHECK (total_orders >= 0),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);


select full_name, case
						when total_orders > 500 then 'Kim Cương'
                        when total_orders >= 100 then 'Vàng'
                        when total_orders is null then 'Chưa xếp hạng'
                        else 'Bạc'
				  end as ranking 
from users;