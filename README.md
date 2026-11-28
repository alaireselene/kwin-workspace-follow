# KWin Workspace Follow

Một cửa sổ thử theo focus qua cả năm workspace.

https://github.com/user-attachments/assets/f7a5360a-a3a0-4246-adfe-e053fc13069a

Tiện ích KWin đưa cửa sổ đang chọn sang workspace đích và giữ focus trên cửa sổ đó. Phím tắt áp dụng cho năm virtual desktop đầu tiên. [Mã KWin script](package/contents/code/main.js)

## Điều kiện

Cần Fedora KDE Plasma 6 chạy Wayland và một phiên KDE đang hoạt động. Nếu thiếu Python D-Bus, cài `python3-dbus` bằng DNF. Chạy trình cài bằng tài khoản desktop. Bản hiện tại được kiểm tra trên Plasma 6.8.3.

## Cài lại sau khi reset máy

Mở terminal trong phiên KDE, đi tới thư mục repo rồi chạy

```bash
cd /path/to/kwin-workspace-follow
./install.sh
```

Mở **System Settings → Window Management → KWin Scripts** và xác nhận **Move Window and Follow** đang bật. Tạo năm virtual desktop trong System Settings nếu muốn dùng đủ năm phím. Để chuyển workspace mà không mang theo cửa sổ, gán `Meta+1` đến `Meta+5` cho **Switch to Desktop 1–5** trong **Shortcuts**.

Trình cài chỉ nhả các phím native Window to Desktop 1 đến 5 khi phát hiện đúng binding dự kiến, đồng thời lưu bản sao `kglobalshortcutsrc`. Các phím mới Meta+Shift+1 đến Meta+Shift+5 dùng để chuyển cửa sổ đang chọn và theo sang desktop tương ứng. [Metadata gói](package/metadata.json)

## Kiểm tra nhanh

Mở một cửa sổ thông thường trên desktop hiện tại, nhấn Meta+Shift+1 hoặc phím tương ứng đã cấu hình, rồi xác nhận cửa sổ xuất hiện ở Desktop 1 và màn hình đã chuyển theo. Cửa sổ desktop hoặc dock không bị di chuyển.

## Gỡ thủ công và giới hạn nâng cấp

Tắt **Move Window and Follow** trong System Settings, rồi gỡ gói bằng KPackage.

```bash
kpackagetool6 --type=KWin/Script --remove workspace-follow
```

Gán lại phím **Window to Desktop 1–5** theo nhu cầu trong System Settings. Bản sao cấu hình nằm trong `$XDG_STATE_HOME/kwin-workspace-follow`, mặc định dưới `~/.local/state`. Sau khi nâng Plasma, kiểm tra lại thao tác chuyển và giữ focus.
