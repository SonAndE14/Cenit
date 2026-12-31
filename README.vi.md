<!-- CenitVN-auto-vi -->
<div align="center">

<img width="50%" alt="Cenit" src="https://github.com/user-attachments/assets/8c715a53-a0df-4780-9dd4-09ce3ccd9043" />

### Dock nhẹ lấy cảm hứng từ macOS cho Windows 10 và 11

  Cenit thay thanh tác vụ của Windows bằng một dock có thể tùy chỉnh và thanh
  menu tùy chọn phong cách macOS.

  Hỗ trợ Linux đang được phát triển. Đọc [thư gửi người dùng Linux](https://github.com/SonAndE14/Cenit/blob/linux-port/LINUX.md).

  [English](README.md) · [Español](README.es.md) · [Français](README.fr.md) · [فارسی](README.fa.md) · [Deutsch](README.de.md) · **Tiếng Việt**

</div>

<img width="1500" height="436" alt="Dock và thanh menu của Cenit" src="https://github.com/user-attachments/assets/3c91b488-214d-453d-a8c2-a9e0dc7f245e" />

| Thú cưng Clawd | Hiệu ứng Genie khi thu nhỏ |
| :---: | :---: |
| ![Clawd, dock và thanh menu](https://github.com/user-attachments/assets/580b235e-6141-493a-a333-8f2b96f3acca) | ![Cửa sổ thu nhỏ vào dock với hiệu ứng Genie](https://github.com/user-attachments/assets/878503a8-7286-445d-826b-41c18da013bc) |

## Đảo (Island)

Đảo cong của Cenit treo trên thanh menu, hiển thị hạn mức sử dụng AI, nhạc và
kệ tệp. Bạn cũng có thể dùng đảo làm thanh trên cùng, gom trợ lý AI, nhạc và
kệ tệp vào một nơi.

| Đảo usage AI (minh họa) | Đảo làm thanh trên cùng (minh họa) |
| :---: | :---: |
| ![Đảo usage AI của Cenit, đóng và mở](assets/island/island-usage.svg) | ![Đảo Cenit làm thanh trên cùng với trợ lý AI, nhạc và kệ tệp](assets/island/island-bar.svg) |

## Tính năng

- Dock kính với phóng đại biểu tượng mượt mà theo con trỏ.
- Chọn cạnh màn hình cho dock trong Cài đặt → Dock → *Vị trí trên màn hình*:
  trái, dưới hoặc phải (mặc định là dưới).
- Mở, ghim, sắp xếp và quản lý ứng dụng, kể cả ứng dụng gần đây và cửa sổ đang mở.
- Nhóm nhiều ứng dụng được ghim vào một biểu tượng; nhấp để mở quạt và kéo ra để tách.
- Thu nhỏ cửa sổ vào biểu tượng ứng dụng với hiệu ứng Genie, hoặc xem bản xem trước trực tiếp.
- Kéo và thả tệp vào ứng dụng, Downloads hoặc Thùng rác.
- Thanh menu trên cùng với ứng dụng đang hoạt động, đồng hồ, mạng, âm lượng, pin,
  ngôn ngữ nhập, biểu tượng khay ẩn và các nút Tìm kiếm / Xem tác vụ.
- Đảo cong theo dõi hạn mức của Claude Code, Codex, OpenCode Go, Z.ai GLM,
  Gemini CLI và Antigravity.
- Kệ tệp trên đảo: thả tệp vào thanh menu để giữ bản sao, rồi kéo vào bất kỳ
  ứng dụng nào. Tối đa 512 MB mỗi tệp; kệ được dọn khi thoát Cenit.
- Ứng dụng Cài đặt riêng với thay đổi trực tiếp và hiệu ứng Genie có thể điều chỉnh.
  Mười lăm ngôn ngữ, kể cả tiếng Việt.

Hiệu ứng Genie **bật theo mặc định** và có thể tắt trong Cài đặt → Cửa sổ.

## Cài đặt

**[Tải Cenit-Setup.exe](https://github.com/SonAndE14/Cenit/releases/latest/download/Cenit-Setup.exe)**
(Windows 10 bản 1903 trở lên hoặc Windows 11; 64 bit) hoặc chọn phiên bản trong
[Releases](https://github.com/SonAndE14/Cenit/releases).

Chạy `Cenit-Setup.exe`; ứng dụng tự cài cho người dùng hiện tại, không cần quyền
quản trị. Để thoát và khôi phục thanh tác vụ Windows, nhấp chuột phải vào dock →
*Thoát Cenit*.

## Chạy từ mã nguồn

Yêu cầu: Windows 10 (1903+) hoặc Windows 11, Rust với toolchain MSVC và Build Tools
C++, cùng Node.js và pnpm.

```powershell
cargo run -p cenit
```

Để chạy ứng dụng Cài đặt:

```powershell
cd apps\settings
pnpm install
pnpm tauri dev
```

## Kiểm tra

```powershell
cargo fmt --all -- --check
cargo test --workspace --locked
```

## Quyền riêng tư

Cenit không thu thập dữ liệu, không có telemetri và không gửi dữ liệu về dự án.
Xem chi tiết: [cenit.crafter.run/privacy](https://cenit.crafter.run/privacy).
