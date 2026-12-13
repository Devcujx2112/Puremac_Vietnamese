<p align="center">
  <img src="screenshots/vi/tong-quan.png" alt="PureMac - màn hình Tổng quan" width="820">
</p>

<h1 align="center">PureMac</h1>

<p align="center">
  <b>Dọn dẹp và chăm sóc Mac, miễn phí và mã nguồn mở.</b><br>
  Dọn bộ nhớ đệm, gỡ ứng dụng cùng tệp còn sót, khám phá dung lượng và kiểm tra cấu hình bảo vệ.<br>
  Không thu thập dữ liệu, không đăng ký thuê bao.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/macOS-13.0+-blue?style=flat-square" alt="macOS 13.0+">
  <img src="https://img.shields.io/badge/telemetry-none-success?style=flat-square" alt="Không thu thập dữ liệu">
  <a href="LICENSE"><img src="https://img.shields.io/github/license/momenbasel/PureMac?style=flat-square" alt="Giấy phép MIT"></a>
</p>

<p align="center">
  <a href="#cài-đặt">Cài đặt</a> ·
  <a href="#các-chức-năng">Các chức năng</a> ·
  <a href="#quyền-truy-cập-đầy-đủ-vào-đĩa">Quyền truy cập</a> ·
  <a href="#cam-kết">Cam kết</a> ·
  <a href="#kiến-trúc">Kiến trúc</a> ·
  <a href="#đóng-góp">Đóng góp</a>
</p>

---

## Nguồn gốc

Đây là bản cải tiến từ dự án mã nguồn mở [**momenbasel/PureMac**](https://github.com/momenbasel/PureMac) (tác giả [@momenbasel](https://github.com/momenbasel), giấy phép MIT). Mã gốc, lịch sử đóng góp và các tính năng nền tảng thuộc về dự án gốc. Mọi bản cải tiến được giữ theo cùng giấy phép MIT; xem [LICENSE](LICENSE).

Các thay đổi so với bản gốc được liệt kê ở mục [Những điểm đã cải tiến](#những-điểm-đã-cải-tiến).

## Giới thiệu

PureMac là ứng dụng macOS viết bằng SwiftUI. Ứng dụng giúp bạn xem Mac đang dùng dung lượng vào đâu, dọn các tệp có thể xóa an toàn và gỡ ứng dụng cùng tệp liên quan. Mọi thao tác xóa đều cần bạn xem lại và xác nhận. Phần lớn thao tác xóa đưa tệp vào Thùng rác trước.

Ứng dụng chạy cục bộ. Trừ việc kiểm tra bản cập nhật Homebrew, PureMac không gửi dữ liệu đi đâu.

## Những điểm đã cải tiến

So với bản gốc [momenbasel/PureMac](https://github.com/momenbasel/PureMac), bản này cập nhật các phần sau:

### Giao diện mới
- **Phong cách thương hiệu:** bảng màu tím–xanh (`Brand`) dùng cho nút chính, thẻ tổng quan và các điểm nhấn. Nút "Quét Mac này" và các nút hành động chính dùng gradient.
- **Thanh bên:** mỗi mục có icon nền màu theo nhóm (cam cho dọn dẹp, xanh lá cho bảo vệ và hiệu năng, xanh dương cho ứng dụng, tím cho công cụ dung lượng).
- **Ẩn/hiện thanh bên:** nút **Toggle Sidebar** trên thanh công cụ. Khi ẩn, nội dung chiếm toàn bộ cửa sổ.
- **Sửa lệch giao diện khi chọn mục thanh bên:** bố cục chuyển từ `NavigationSplitView` sang bố cục `HStack` (thanh bên + khung nội dung). Trước đây chọn một số mục cuối (ví dụ "Bộ nhớ đệm người dùng", "Thư mục Node Modules") làm cả cửa sổ bị đẩy lên dưới thanh tiêu đề. Đã kiểm tra lại các mục này.
- **Nhóm thu gọn:** nhóm **Dọn dẹp** và **Dọn dẹp lập trình** bấm được để mở/đóng. Lỗi bấm hai lần khiến nhóm mở rồi đóng ngay đã được sửa.
- **Thẻ nội dung:** các khối thông tin trên trang tính năng là thẻ bo góc có viền mờ, thay cho các dải ngăn bằng đường kẻ.
- **Tiêu đề trang thống nhất** (`PageHeader`, font `pageTitle`) trên các trang tính năng.
- **Trạng thái trống** có biểu tượng trong vòng tròn và nút hành động rõ ràng; **nhãn trạng thái** dạng viên (capsule).
- **Bộ token khoảng cách và bo góc** (`Metrics`) để giữ nhất quán cho mã mới.

### Tab Hiệu năng (làm lại)
- Ba đồng hồ tròn **CPU, Bộ nhớ, Đĩa** với phần trăm và chi tiết dung lượng.
- Biểu đồ **Phút gần nhất** vẽ vùng gradient cho CPU (cyan) và bộ nhớ (tím), trục thời gian thực, trục Y 0–100%.
- Nhãn **Trực tiếp / Đã tạm dừng** cho biết bộ đo có đang chạy không.
- **Lịch sử chạy xuyên suốt:** `SystemMonitor` ghi số liệu từ lúc app khởi động, giữ 10 phút gần nhất. Mở tab khác rồi quay lại, biểu đồ vẫn có dữ liệu.

### Ngôn ngữ
- **Thêm tiếng Việt** (`vi`) với đầy đủ bản dịch `Localizable.strings` (1.129 chuỗi, khớp khóa với bản tiếng Anh và giữ nguyên các chỗ giữ chỗ `%@`, `%lld`).
- Thuật ngữ thống nhất, ví dụ "Tệp còn sót" cho mục orphan files.

### Ghi chú
- Các thay đổi giao diện đang được áp dụng dần. Một số trang vẫn còn chuỗi tiếng Anh, ví dụ trang Tính năng của Apple (nội dung từng tính năng và tiêu đề tab "Features").
- Bố cục thanh bên mới chưa được kiểm tra đầy đủ trên mọi tab; báo lại nếu thấy trang nào lệch.
- Chức năng gốc (quét, dọn, gỡ cài đặt, kiểm tra bảo vệ, cập nhật Homebrew…) giữ nguyên logic. Các thay đổi chủ yếu nằm ở lớp giao diện.

## Cài đặt

Yêu cầu: macOS 13.0 trở lên, Xcode (có công cụ dòng lệnh).

### Build từ mã nguồn

```bash
brew install xcodegen
git clone https://github.com/momenbasel/PureMac.git
cd PureMac
xcodegen generate
xcodebuild -project PureMac.xcodeproj -scheme PureMac -configuration Release \
  -derivedDataPath build build CODE_SIGNING_ALLOWED=NO
open build/Build/Products/Release/PureMac.app
```

Bản build này chỉ chạy trên chính máy đã build. Nếu macOS chặn khi mở lần đầu, chuột phải vào app và chọn **Mở**. Muốn phát hành cho máy khác thì cần ký bằng Apple Developer ID và notarize.

Chạy bộ kiểm thử:

```bash
xcodebuild -project PureMac.xcodeproj -scheme PureMac -destination 'platform=macOS' test CODE_SIGNING_ALLOWED=NO
```

## Các chức năng

Thanh bên chia thành ba nhóm: **Chăm sóc**, **Ứng dụng** và **Công cụ**. Nhóm **Dọn dẹp** và **Dọn dẹp lập trình** nằm trong **Công cụ** và có thể thu gọn. Nhấn **⌘K** để tìm nhanh một công cụ, hoặc nút **Toggle Sidebar** trên thanh công cụ để ẩn/hiện thanh bên.

### 1. Tổng quan

![Tổng quan](screenshots/vi/tong-quan.png)

Hiển thị dung lượng đã dùng và còn trống của ổ khởi động. Nhấn **Quét Mac này** để quét nhanh các khu vực phổ biến có thể dọn. Kết quả xếp theo dung lượng từ lớn đến nhỏ. Bạn có thể lọc theo nhóm, tìm theo tên hoặc đường dẫn, và chỉ xem các mục đã chọn.

Sau khi dọn, màn hình biên nhận cho biết từng tệp đã vào Thùng rác, bị xóa vĩnh viễn hay được công cụ khác quản lý. Với tệp trong Thùng rác, bạn có thể chọn **Put Back** để khôi phục về thư mục gốc. Nút **Lưu biên nhận…** xuất kết quả ra file văn bản.

### 2. Bảo vệ

![Bảo vệ](screenshots/vi/bao-ve.png)

Kiểm tra cấu hình bảo vệ tích hợp của macOS: Gatekeeper, FileVault, tường lửa, System Integrity Protection và XProtect. Kết quả không kiểm tra được sẽ hiện là "không xác định", không được coi là lỗi. Đây là công cụ rà soát cấu hình, **không phải** phần mềm diệt virus.

Phần **Quyền ứng dụng** cho biết ứng dụng nào được truy cập đĩa, vị trí, camera và micro, kèm lối tắt đến cài đặt quyền tương ứng. Phần **Quyền riêng tư trình duyệt** hướng dẫn chỉnh Safari và Chrome. PureMac không tự thay đổi cookie, lịch sử hay tiện ích của trình duyệt.

### 3. Hiệu năng

![Hiệu năng](screenshots/vi/hieu-nang.png)

Theo dõi CPU, bộ nhớ và đĩa theo thời gian thực bằng ba đồng hồ tròn. Biểu đồ **Phút gần nhất** vẽ CPU và bộ nhớ trong 60 giây gần đây.

Bộ đo chạy từ lúc PureMac khởi động và dừng khi app thoát, nên quay lại tab bất kỳ lúc nào cũng thấy dữ liệu từ trước. Mức CPU tính theo tổng công suất của máy. Bộ nhớ là phần đang được dùng, không gồm bộ nhớ đệm.

Phần **Ứng dụng và tiến trình** (mở rộng) liệt kê tiến trình đang dùng tài nguyên. Nút **Mở Giám sát Hoạt động** mở Activity Monitor của macOS để xem chi tiết.

### 4. Tính năng của Apple

![Tính năng của Apple](screenshots/vi/tinh-nang-apple.png)

Tập hợp các tính năng tùy chọn của Apple như Siri, Apple Intelligence, Image Playground và Genmoji, kèm hướng dẫn mở đúng mục cài đặt trên phiên bản macOS đang dùng. PureMac không đọc được trạng thái các công tắc này, nên mở cài đặt không có nghĩa là tính năng đã tắt.

Tab **Bộ nhớ** đo dung lượng của mô hình AI cục bộ, hình nền động, GarageBand và bản sao lưu iPhone/iPad. Các mục do macOS quản lý chỉ để xem, không tính vào dung lượng có thể giải phóng. Bản sao lưu thiết bị chỉ được xóa khi bạn chọn thủ công và xác nhận.

### 5. Gỡ cài đặt

![Danh sách ứng dụng đã cài](screenshots/vi/go-cai-dat-danh-sach.png)

Liệt kê ứng dụng trong `/Applications` và `~/Applications`, kèm dung lượng. Chọn một ứng dụng để xem các tệp liên quan trên máy: preference, bộ nhớ đệm, container, launch agent và log.

![Chi tiết ứng dụng và tệp liên quan](screenshots/vi/go-cai-dat-chi-tiet.png)

Việc tìm tệp liên quan dựa trên thuật toán khớp nhiều tầng (bundle ID, team identifier, entitlement, Spotlight, tên công ty…). Kết quả chỉ là ước đoán, nên bạn cần xem lại từng đường dẫn trước khi xóa. Có ba mức độ khớp: **Strict**, **Enhanced** và **Deep**. Ứng dụng hệ thống của Apple không xuất hiện trong danh sách.

Bạn cũng có thể chuột phải một ứng dụng trong Finder và chọn **Dịch vụ → Gỡ bằng PureMac**.

### 6. Cập nhật ứng dụng

![Cập nhật ứng dụng](screenshots/vi/cap-nhat-ung-dung.png)

Kiểm tra bản cập nhật cho các ứng dụng cài qua Homebrew cask, rồi chọn ứng dụng muốn nâng cấp. PureMac chạy Homebrew với thống kê tắt và hiển thị lỗi nếu có. Ứng dụng cài ngoài Homebrew không nằm trong danh sách; phần dưới có lối tắt đến trang cập nhật App Store.

### 7. Tệp còn sót

![Tệp còn sót](screenshots/vi/tep-con-sot.png)

Quét `~/Library` để tìm tệp mà ứng dụng đã xóa để lại. PureMac so sánh với bundle ID và tên của mọi ứng dụng đang cài. Bạn chọn tệp muốn xóa rồi xem lại trước khi xác nhận. Tệp đã bỏ qua sẽ không xuất hiện ở lần quét sau.

### 8. Khám phá dung lượng

![Khám phá dung lượng](screenshots/vi/kham-pha-dung-luong.png)

Chọn một thư mục để xem thư mục con và tệp nào chiếm nhiều dung lượng nhất. Nhấn **⌘F** để tìm trong thư mục hiện tại. Dung lượng là ước tính theo khối đĩa đã cấp phát. Hard link và bản sao APFS dùng chung chỉ được tính một lần. Các mục bị bỏ qua hoặc không truy cập được sẽ được báo cáo.

### 9. Tìm tệp trùng lặp

![Tìm tệp trùng lặp](screenshots/vi/tim-tep-trung-lap.png)

Nhóm tệp có cùng kích thước và cùng mã băm SHA-256. Chọn bản giữ lại, các bản còn lại được chuyển vào Thùng rác sau khi xác nhận và kiểm tra lại. Dọn Thùng rác là bước riêng.

### 10. Ảnh tương tự

![Ảnh tương tự](screenshots/vi/anh-tuong-tu.png)

So sánh ảnh trong một thư mục theo màu sắc, tỉ lệ khung và mã băm cảm nhận, rồi hiển thị các cặp giống nhau để bạn xem cạnh nhau. Tối đa 500 ảnh và 10.000 mục mỗi lần quét. Ứng dụng không tự xóa ảnh nào. Thư viện ảnh, gói ứng dụng, liên kết tượng trưng và tệp chỉ có trên đám mây bị bỏ qua.

### 11. Dọn dẹp

![Danh mục dọn dẹp](screenshots/vi/don-dep-danh-muc.png)

Nhóm **Dọn dẹp** gồm các danh mục: rác hệ thống, bộ nhớ đệm người dùng, tệp Mail, Thùng rác, tệp lớn và cũ. Mỗi danh mục có nút **Quét nhóm này** riêng. Bạn xem danh sách, chọn mục, rồi nhấn nút xem lại ở cuối danh sách để kiểm tra các mục đã chọn trước khi xóa.

Mục bấm chuột phải để luôn loại trừ đường dẫn đó khỏi các lần dọn sau.

### 12. Dọn dẹp lập trình

Dành cho nhà phát triển: dữ liệu DerivedData, Archives và runtime simulator của Xcode; cache Homebrew, npm, yarn, pnpm; cache của Bun, uv, pip, Poetry, CocoaPods, Gradle, Cargo, Go và nhiều công cụ khác; cùng cache Docker (image, container, build cache). Một số mục như runtime simulator không được chọn sẵn và phải xóa thủ công. Chi tiết xem [docs/DEV-TOOL-CACHES.md](docs/DEV-TOOL-CACHES.md).

### 13. Cài đặt

![Cài đặt - Chung](screenshots/vi/cai-dat-chung.png)

Mở bằng **PureMac → Cài đặt…** hoặc biểu tượng bánh răng ở góc dưới thanh bên. Các tab:

- **Chung:** giao diện (theo hệ thống, sáng, tối), hiệu ứng chuyển cảnh, ngôn ngữ, quyền truy cập đầy đủ vào đĩa, mở khi đăng nhập.
- **Dọn dẹp:** loại trừ đường dẫn và các tùy chọn dọn tự động.
- **Lịch:** chu kỳ quét tự động khi app đang chạy.
- **Cập nhật:** kiểm tra phiên bản PureMac mới trên GitHub. Không tự cài đặt.

Tính năng **Hướng dẫn thiết lập** (màn hình chào mừng) mở từ menu Trợ giúp.

## Quyền truy cập đầy đủ vào đĩa

PureMac cần **Quyền truy cập đầy đủ vào đĩa** để đọc các vị trí macOS ẩn với mọi ứng dụng, như dữ liệu Mail, Safari và container của ứng dụng. Thiếu quyền này, một số danh mục dọn dẹp và việc quét container sẽ không đầy đủ.

Cấp quyền tại **Cài đặt Hệ thống → Quyền riêng tư và bảo mật → Truy cập đầy đủ vào đĩa**. Sau đó mở lại PureMac. Có thể bắt đầu quét mà chưa cấp quyền; phần bị hạn chế sẽ được báo rõ.

## Cam kết

- **Xóa có kiểm soát.** Gỡ ứng dụng, dọn tệp còn sót và xóa bản trùng lặp đưa tệp vào Thùng rác. Một số thao tác có thể xóa vĩnh viễn: dọn theo danh mục, dọn tự động theo lịch, dọn Thùng rác, dọn runtime Docker/Xcode, xóa snapshot cục bộ và các thao tác cần quyền quản trị. Luôn xem lại trước khi xác nhận.
- **Không thu thập dữ liệu.** Không có analytics, báo cáo lỗi tự động hay kết nối mạng tới nhà phát triển.
- **Không làm quá.** PureMac không hứa "giải phóng dung lượng purgeable" hay "tăng tốc Mac". Dung lượng purgeable do macOS tự quản lý.
- **Có thể kiểm chứng.** Mã nguồn MIT. Logic quyết định tệp nào bị xóa nằm trong [`PureMac/Services`](PureMac/Services) và [`PureMac/Logic/Scanning`](PureMac/Logic/Scanning).

## Kiến trúc

```
PureMac/
  Logic/Scanning/   - Công cụ quét, cơ sở dữ liệu vị trí, quy tắc theo ứng dụng
  Models/           - Mô hình dữ liệu và lỗi có kiểu
  Services/         - Quét, dọn, công cụ tệp, bảo vệ, cập nhật, lịch
  ViewModels/       - Trạng thái ứng dụng tập trung (AppState)
  Views/            - Giao diện SwiftUI
    Apps/           - Gỡ cài đặt
    Components/     - Thành phần dùng chung, giao diện, sheet quyền
    Orphans/        - Tệp còn sót
    Tools/          - Khám phá, trùng lặp, ảnh, bảo vệ, hiệu năng, cập nhật
    Settings/       - Cài đặt
```

Các thành phần chính:
- **AppPathFinder:** thuật toán khớp nhiều tầng để tìm tệp liên quan tới ứng dụng.
- **CleaningEngine:** xóa có kiểm tra liên kết tượng trưng và danh sách đường dẫn được phép. Quyền quản trị chỉ dùng cho các đường dẫn trong danh sách riêng.
- **SystemMonitor:** lấy số liệu CPU, bộ nhớ, đĩa và giữ lịch sử 10 phút gần nhất.

## Đóng góp

Xem [CONTRIBUTING.md](CONTRIBUTING.md). Các việc đang cần:
- Bộ lọc kích thước và ngày theo danh mục
- Thêm kiểm thử cho `AppState` và công cụ quét
- Dịch thuật và thiết kế biểu tượng

Nếu phát hiện lỗ hổng bảo mật, vui lòng mở một security advisory riêng tư thay vì issue công khai.

## Ghi nhận

- Dự án gốc: [momenbasel/PureMac](https://github.com/momenbasel/PureMac) của [@momenbasel](https://github.com/momenbasel).
- Các cải tiến giao diện, tab Hiệu năng và bản tiếng Việt được thực hiện trong bản fork này.

## Giấy phép

MIT. Xem [LICENSE](LICENSE). Giấy phép gốc của dự án [momenbasel/PureMac](https://github.com/momenbasel/PureMac) cũng là MIT; giữ nguyên thông báo bản quyền khi sử dụng lại.
