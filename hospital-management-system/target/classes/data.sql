-- Initial data for Hospital Management System

-- Insert default admin user (password: admin123)
INSERT IGNORE INTO users (id, username, password, email, role, enabled) 
VALUES (1, 'admin', '$2a$10$8.UnVuG9HHgffUDAlk8qfOuVGkqRzgVymGe07xd00DMxs.AQubh4a', 'admin@hospital.com', 'ADMIN', TRUE);

-- Insert departments
INSERT IGNORE INTO departments (id, name, description, head_of_department) VALUES
(1, 'Khoa Nội', 'Khoa điều trị các bệnh nội khoa', 'BS. Nguyễn Văn A'),
(2, 'Khoa Ngoại', 'Khoa phẫu thuật và điều trị ngoại khoa', 'BS. Trần Thị B'),
(3, 'Khoa Nhi', 'Khoa chăm sóc và điều trị trẻ em', 'BS. Lê Văn C'),
(4, 'Khoa Sản', 'Khoa chăm sóc sức khỏe phụ nữ và thai sản', 'BS. Phạm Thị D'),
(5, 'Khoa Tim Mạch', 'Khoa điều trị các bệnh về tim mạch', 'BS. Hoàng Văn E');

-- Insert sample doctors
INSERT IGNORE INTO doctors (id, full_name, specialization, phone, email, department_id, available_from, available_to) VALUES
(1, 'BS. Nguyễn Văn A', 'Bác sĩ Nội khoa', '0901234567', 'nguyenvana@hospital.com', 1, '08:00:00', '17:00:00'),
(2, 'BS. Trần Thị B', 'Bác sĩ Phẫu thuật', '0901234568', 'tranthib@hospital.com', 2, '08:00:00', '17:00:00'),
(3, 'BS. Lê Văn C', 'Bác sĩ Nhi khoa', '0901234569', 'levanc@hospital.com', 3, '08:00:00', '16:00:00'),
(4, 'BS. Phạm Thị D', 'Bác sĩ Sản khoa', '0901234570', 'phamthid@hospital.com', 4, '08:00:00', '17:00:00'),
(5, 'BS. Hoàng Văn E', 'Bác sĩ Tim mạch', '0901234571', 'hoangvane@hospital.com', 5, '09:00:00', '18:00:00'),
(6, 'BS. Võ Thị F', 'Bác sĩ Nội khoa', '0901234572', 'vothif@hospital.com', 1, '13:00:00', '21:00:00'),
(7, 'BS. Đặng Văn G', 'Bác sĩ Nhi khoa', '0901234573', 'dangvang@hospital.com', 3, '14:00:00', '22:00:00');
