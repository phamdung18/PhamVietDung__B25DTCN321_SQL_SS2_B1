CREATE TABLE Products (
    ID INT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Price DECIMAL(18, 4) NOT NULL,
    Description TEXT
);

/*
1. Sai lệch tiền bạc -> do kiểu DECIMAL(18, 2)
Price DECIMAL(18, 2) nghĩa là:
Tổng 18 chữ số
Chỉ 2 chữ số sau dấu phẩy
*Giải thích: 
Nếu hệ thống có các phép tính như:
chiết khấu %
thuế
tỷ giá
Kết quả trung gian sẽ bị làm tròn về 2 chữ số, gây sai số nhỏ mỗi lần tính.



2. Lãng phí bộ nhớ --> do VARCHAR(255)
ProductName VARCHAR(255)

*Giải thích:
255 là overkill nếu:
Tên sản phẩm thường chỉ 20–50 ký tự
VARCHAR vẫn có overhead:
1–2 byte để lưu độ dài
cấp phát không tối ưu trong index/cache

*/