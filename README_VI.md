# SWEET.HOME – Bản vá đăng tin thật trong cổng khách hàng dịch vụ

## Mục tiêu
- Dùng riêng session `serviceUser` trong cổng khách hàng dịch vụ; không fallback sang session `user` của website công khai.
- Tin bất động sản được tạo/cập nhật qua `PropertiesController` và các facade/entity hiện có; kiểm tra và trừ quota đúng loại `REAL_ESTATE`.
- Hồ sơ khách sạn và loại phòng được ghi vào các bảng `dbo.hotels`, `dbo.hotel_room_types`; kiểm tra và trừ quota loại `HOTEL`.
- Các truy vấn native SQL trong `HotelCustomerAdminBean` chuyển sang tham số positional `?` để tránh trường hợp SQL Server nhận nguyên chuỗi `:uid` và báo lỗi cú pháp.
- Cổng bất động sản dùng shell độc lập, không điều hướng sang `Template/dashboard/index.xhtml`; phần CRUD hiện có được nhúng trực tiếp từ fragment `Template/dashboard/properties.xhtml`.
- Bỏ liên kết chuyển sang cổng bất động sản không kiểm tra quyền trong trang khách sạn. Việc chuyển cổng nên đi qua trang `service-home.xhtml`/định tuyến quyền dịch vụ.

## Các file cần chép đè
Chép các thư mục `Sweet_Home_-war` trong ZIP vào đúng dự án WAR trong NetBeans, cho phép ghi đè 4 file tương ứng.

## Điều kiện database
- Cơ sở dữ liệu phải có `dbo.hotels`, `dbo.hotel_room_types` theo schema trong `database/create_hotel_booking_system.sql`.
- Bảng `dbo.properties`, `dbo.property_images`, categories/areas và các facade/entity tương ứng phải tồn tại như source hiện tại.
- `dbo.packages.service_type` phải phân loại chính xác `REAL_ESTATE` và `HOTEL`; quota được đọc từ gói đang active, còn hạn.
- Người mua gói phải đăng nhập qua service auth để `serviceUser` được đặt trong HTTP session.

## Hành vi đăng tin
- Bất động sản: dữ liệu được lưu theo luồng CRUD hiện có; tin mới tạo ở trạng thái `draft`/chưa duyệt theo logic hiện hữu. Hạn mức được trừ sau khi lưu bản ghi thành công.
- Khách sạn: hồ sơ được lưu trạng thái `DRAFT`, sau đó khách bổ sung loại phòng và bấm gửi duyệt để chuyển `PENDING`. Chỉ khi hệ thống quản trị duyệt và chuyển `PUBLISHED` thì danh sách công khai mới nên hiển thị hồ sơ đó. Đây là quy trình duyệt, không tự công khai ngay khi khách tạo nháp.
- Sửa/ẩn tin chỉ tác động dữ liệu thuộc đúng `serviceUser` đang đăng nhập.

## Đã kiểm tra trong gói này
- XML well-formed cho `real-estate.xhtml` và `hotel.xhtml`.
- Đã rà soát tham số native SQL trong `HotelCustomerAdminBean` chuyển sang positional parameters.
- Đã kiểm tra các lời gọi quota bất động sản dùng rõ `REAL_ESTATE`.

## Chưa thể xác nhận trong môi trường đóng gói
Chưa chạy được build NetBeans/GlassFish trên máy của bạn, chưa kết nối SQL Server thực tế, chưa test upload ảnh qua trình duyệt, chưa test phê duyệt từ admin và chưa kiểm tra giao diện public sau khi dữ liệu được duyệt. Vui lòng backup dự án và database trước khi áp dụng; sau đó Clean and Build cả EJB và WAR.
