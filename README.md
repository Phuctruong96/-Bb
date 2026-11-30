# Vở Ngữ Pháp A1–C2 · ứng dụng iOS

Ứng dụng luyện ngữ pháp tiếng Anh từ A1 đến C2, giải thích bằng tiếng Việt. Ứng dụng chạy **offline hoàn toàn**, còn tiến độ được lưu trong bộ nhớ của iPhone (`Documents/progress.json`).

```
NguPhap/
├── project.yml                  # cấu hình XcodeGen (tự sinh file .xcodeproj)
├── Sources/
│   ├── NguPhapApp.swift         # app SwiftUI + WKWebView + lưu tiến độ
│   └── Assets.xcassets/         # icon ứng dụng
├── Web/index.html               # toàn bộ chương trình học (bài giảng, bài tập, SRS)
└── .github/workflows/build-ipa.yml   # build .ipa trên máy Mac đám mây của GitHub
```

Một file .ipa phải được **ký bằng Apple ID của bạn** thì mới cài lên iPhone được. Bạn có hai cách để làm việc này.

---

## Cách A: Không cần máy Mac (GitHub Actions + Sideloadly)

1. Tạo một repository mới trên GitHub, rồi tải toàn bộ thư mục này lên. Repository có thể để private.
2. Vào tab **Actions** → chọn **Build IPA** → bấm **Run workflow**. Bản build mất khoảng 3–5 phút.
3. Khi build xong, mở lần chạy đó và tải **NguPhap-ipa** ở mục *Artifacts*. Giải nén ra sẽ được `NguPhap-unsigned.ipa`.
4. Cài **Sideloadly** (Windows/macOS) từ sideloadly.io, rồi cắm iPhone vào máy tính.
5. Kéo file .ipa vào Sideloadly, nhập Apple ID và bấm **Start**. Sideloadly sẽ ký và cài app lên máy.
6. Trên iPhone, làm hai bước sau:
   - Vào **Cài đặt → Cài đặt chung → Quản lý VPN & thiết bị** và chọn *Tin cậy* Apple ID của bạn.
   - Với iOS 16 trở lên, bật **Cài đặt → Quyền riêng tư & Bảo mật → Chế độ nhà phát triển** rồi khởi động lại máy.

> Nếu dùng Apple ID miễn phí, app hết hạn sau 7 ngày và cần ký lại bằng Sideloadly. Tiến độ học **không mất** khi ký lại. Nếu muốn app tự gia hạn, bạn có thể dùng AltStore. Tài khoản Apple Developer (99 USD/năm) cho thời hạn 1 năm.

## Cách B: Có máy Mac (Xcode)

```bash
brew install xcodegen
cd NguPhap
xcodegen generate
open NguPhap.xcodeproj
```

Trong Xcode, làm theo thứ tự:
1. Chọn target **NguPhap** → tab **Signing & Capabilities** → chọn **Team** là Apple ID của bạn.
2. Nếu Xcode báo trùng Bundle Identifier, đổi `com.example.nguphap` thành một tên riêng.
3. Cắm iPhone vào máy, chọn iPhone làm đích chạy rồi bấm ▶︎ **Run**.

Nếu cần file .ipa, dùng **Product → Archive** → **Distribute App**. Với Apple ID miễn phí thì chọn *Development*; với tài khoản trả phí thì chọn *Ad Hoc*.

---

## Sao lưu tiến độ

Mở tab **Tiến độ** → **Sao chép mã sao lưu**. Để khôi phục trên máy khác, dán mã đó vào ô *Khôi phục*.
