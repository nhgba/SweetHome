# SWEET.HOME - Test Mode Package Flow (V3)

## Mục tiêu theo yêu cầu
- Giữ nguyên danh mục, tên gói, giá niêm yết, thời hạn và số lượt đăng.
- Không thu tiền, không tạo Payment, không tạo Transaction và không mở cổng thanh toán.
- Khi bấm chọn gói, server lưu ID gói vào session.
- Nếu chưa đăng nhập: chuyển đến form đăng ký/đăng nhập thật của SWEET.HOME.
- Nếu đăng ký từ luồng chọn gói: tạo tài khoản local thật, tự đăng nhập và cấp quyền dùng thử gói đã chọn.
- Nếu đã có tài khoản: đăng nhập rồi cấp quyền gói đã chọn.
- Chuyển đến cổng riêng Bất động sản hoặc Khách sạn theo service_type của gói.
- Quyền gói chỉ được cấp từ session đã xác thực và ID gói được kiểm tra lại ở database.

## Tệp đã thay đổi / thêm
- `Sweet_Home_-war/src/java/vip/VipBean.java`: chuyển hành động chọn gói sang test activation, giữ package ID trong session.
- `Sweet_Home_-war/src/java/vip/DemoPackageActivationService.java`: cấp quyền thử nghiệm không qua Payment/Transaction; thay gói đang active cùng loại dịch vụ.
- `Sweet_Home_-war/src/java/login/Login.java`: sau đăng ký từ luồng mua gói tự đăng nhập; sau đăng nhập hoặc đăng ký kích hoạt gói đang chờ và điều hướng.
- `Sweet_Home_-war/src/java/vip/RealEstateCustomerPortalBean.java`: kiểm tra quyền truy cập cổng Bất động sản.
- `Sweet_Home_-war/src/java/hotels/HotelCustomerAdminBean.java`: kiểm tra quyền truy cập cổng Khách sạn.
- `Sweet_Home_-war/web/Template/vip/packages.xhtml`: ghi chú chế độ thử nghiệm; không thay đổi tên/giá gói.
- `Sweet_Home_-war/web/Template/customer-admin/*.xhtml`: hai trang cổng dịch vụ.
- `database/V003_test_mode_package_categories.sql`: thêm/chuẩn hóa service_type theo vip_level (1-3 bất động sản, 4-6 khách sạn).

## Cách áp dụng
1. Sao lưu database và source hiện tại.
2. Giải nén ZIP patch tại thư mục tạm.
3. Chép đè đúng các thư mục `Sweet_Home_-war/...` vào project WAR hiện tại.
4. Chạy `database/V003_test_mode_package_categories.sql` trên đúng database SWEET.HOME.
5. Mở NetBeans, Clean and Build cả EJB và WAR.
6. Deploy lên GlassFish.
7. Truy cập `/Template/vip/packages.xhtml`, chọn gói Bất động sản hoặc Khách sạn.
8. Đăng ký tài khoản mới. Tài khoản sẽ tự đăng nhập, được cấp gói test và chuyển đến đúng portal.
9. Đăng xuất, đăng nhập bằng tài khoản khác và thử chọn gói còn lại.

## Lưu ý quan trọng
- Giá vẫn hiển thị để kiểm thử catalogue, nhưng KHÔNG được trừ tiền. Không có Payment/Transaction nào được tạo bởi luồng test này.
- `DemoPackageActivationService` là chế độ thử nghiệm. Trước khi tích hợp cổng thanh toán, cần chuyển `VipBean.buy()` trở lại tạo đơn thanh toán và chỉ gọi `VipUpgradeService.confirmSuccessAndActivate()` sau khi callback thanh toán được xác thực phía server.
- Không xóa hoặc thay đổi `login.xhtml`; giao diện đăng nhập/đăng ký hiện tại được giữ nguyên.
- Không tự động đổi giá, thời hạn hoặc post_limit của các gói đang có.
- Script migration phân loại theo `vip_level`; cần kiểm tra catalogue nếu bạn đã gán vip_level khác quy ước.
- Chế độ test hiện tại khi mua gói khác cùng loại sẽ kết thúc gói đang active cùng loại và bắt đầu gói mới ngay, để thuận tiện kiểm thử. Gói của dịch vụ còn lại không bị ảnh hưởng.
- Các trang portal cần database schema khách sạn đã có các bảng `hotels` và `hotel_room_types`; kiểm tra các cột trong database trước khi deploy.
- Cổng Bất động sản hiện liên kết đến dashboard/quản lý tin hiện hữu; không tạo dữ liệu giả mới.

## Kiểm tra đã chạy
- Kiểm tra tính toàn vẹn ZIP.
- Kiểm tra well-formed XML cho các XHTML đã thay đổi.
- Build Ant chưa chạy thành công trong môi trường đóng gói này do thiếu cấu hình `libs.CopyLibs.classpath` của NetBeans/GlassFish; cần Clean and Build trên máy NetBeans của bạn.
