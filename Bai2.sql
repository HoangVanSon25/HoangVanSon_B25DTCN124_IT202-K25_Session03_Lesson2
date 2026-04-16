-- 1. Cấu trúc bảng ban đầu
CREATE TABLE SHIPPERS (
    ShipperID INT PRIMARY KEY auto_increment,
    ShipperName VARCHAR(255),
    Phone VARCHAR(20)
);

-- 2. DÒNG LỆNH LỖI 1: Hệ thống báo "Syntax Error"
-- Hãy tìm xem dấu nháy đơn đang bị thiếu ở đâu?
-- lỗi Syntax Error do thiếu 1 dấu nháy đơn sau giao hàng nhanh tại vì đây là 1 chuỗi ký tự chính nó dã gây ra lỗi này và đây là đoạn mã đã sửa 
INSERT INTO SHIPPERS (ShipperName, Phone)
VALUES ('Giao Hàng Nhanh', '0901234567');
select * from  shippers;
-- 3. DÒNG LỆNH LỖI 2: Hệ thống chạy được nhưng dữ liệu bị "Kẹt" (Thiếu thông tin)
-- Tại sao cột Phone lại bị NULL trong trường hợp này?
-- trường hợp này là do nhân viên không nhập giá trị cho trường số điẹn thoại
-- nên mặc định nó sẽ là null thay vì thế chúng ta có thể để 1 cái ràng buộc là not null để cho nhân viên biết trường này không thể bỏ trống 
-- sửa lại đoạn mã này 
INSERT INTO SHIPPERS (ShipperName, Phone)
VALUES ('Viettel Post', '0876162678');