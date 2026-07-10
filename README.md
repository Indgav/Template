# 🌟 Elite Human-AI Workspace Template

Bộ khung boilerplate chuẩn hóa tối ưu nhất hiện nay dành cho lập trình viên làm việc cùng các trợ lý AI (AI Agents như Cursor, Gemini, Claude, Github Copilot). 

Dự án này cung cấp toàn bộ quy tắc ứng xử (Behavioral Rules), quy chuẩn viết code (Coding Conventions), chỉ dẫn thiết kế giao diện thế hệ mới (World-Class Design System) và hệ thống kiểm soát chất lượng tự động (Enforcement Tooling Flat Configs) để biến mọi dự án mới thành một môi trường làm việc chung siêu hiệu quả giữa người và máy.

---

## 🗺️ Bản Đồ Hệ Thống Quy Chuẩn

Mỗi tệp tin Markdown đóng vai trò như một mô-đun chỉ thị độc lập giúp AI Agent hiểu chính xác bối cảnh và quy trình làm việc:

| File | Vai trò đối với AI Agent | Khi nào Agent bắt buộc phải đọc |
|---|---|---|
| 📜 **[AGENTS.md](file:///home/ev/Documents/files/AGENTS.md)** | Định hướng hành vi ứng xử, cách dùng tool, giới hạn retry để tránh deadlock, quy tắc giao tiếp. | **Bắt buộc đọc đầu tiên** khi nhận bất kỳ yêu cầu nào. |
| 🛠️ **[RULE.md](file:///home/ev/Documents/files/RULE.md)** | Quy tắc viết code tối giản, bảo mật, quy chuẩn Git, cấu trúc thư mục và chi tiết các stack (TS, Python, Go, Rust, PHP, Bash, SQL). | **Trước khi** viết, chỉnh sửa hoặc refactor mã nguồn. |
| 🎯 **[SKILL.md](file:///home/ev/Documents/files/SKILL.md)** | Hướng dẫn kỹ thuật thực thi: Quy trình refactor an toàn, tối ưu hiệu năng, kỹ thuật debug, viết tài liệu và kiểm thử (Testing Strategy). | Khi thực hiện sửa lỗi (debug), tối ưu hóa hoặc viết test. |
| 🎨 **[DESIGN.md](file:///home/ev/Documents/files/DESIGN.md)** | Hệ thống Design Tokens: Bảng màu HSL cao cấp, Typography fluid `clamp()`, bóng đổ đa lớp vật lý, hiệu ứng mờ kính Apple (Glassmorphism). | Khi nhiệm vụ yêu cầu dựng layout, chỉnh sửa CSS hoặc Token giao diện. |
| 🎛️ **[DESIGN-COMPONENTS.md](file:///home/ev/Documents/files/DESIGN-COMPONENTS.md)** | Đặc tả chi tiết từng component (Buttons, Bento Grids, Toasts, Command Palette, Status Pulse). | Chỉ load khi bắt đầu thiết kế hoặc sửa một Component cụ thể. |
| 💡 **[PROMPT.md](file:///home/ev/Documents/files/PROMPT.md)** | Các khuôn mẫu câu lệnh (Prompt templates) tối ưu giúp bạn giao tiếp và ra lệnh cho Agent chạy tốt nhất. | Dành cho con người (Human) copy-paste khi ra lệnh cho AI. |

---

## 🚀 Quy Trình Khởi Tạo Dự Án Mới (Bootstrapping)

Để khởi tạo dự án mới từ Template này một cách tự động và sạch sẽ, hãy chọn 1 trong 2 cách sau:

### Cách 1: Sử dụng GitHub Template (Khuyên dùng)
1. Trên giao diện GitHub của kho lưu trữ này, bấm **"Use this template"** -> **"Create a new repository"**.
2. Clone repository mới của bạn về máy.
3. Chạy lệnh cài đặt tự động tương ứng với Hệ điều hành của bạn tại root dự án mới:
   * **Linux/macOS:** `chmod +x setup.sh && ./setup.sh`
   * **Windows (PowerShell):** `.\setup.ps1`
4. Chọn stack công nghệ của bạn. Script sẽ tự động xóa các file cấu hình thừa, tự cấu hình các pre-commit hooks tương ứng và dọn dẹp chính nó.

### Cách 2: Sao chép thủ công & Chạy Script
1. Sao chép toàn bộ thư mục Master này sang thư mục dự án mới.
2. Chạy script cài đặt tự động (`./setup.sh` hoặc `.\setup.ps1`) tại thư mục mới.
3. Script sẽ tự khởi động lại lịch sử Git mới (`git init`) và tối ưu cấu hình cho stack bạn đã chọn.

### Sau khi chạy Script cài đặt:
1. Mở tệp **`CONTEXT.md`** vừa được giữ lại và khai báo bối cảnh dự án mới của bạn:
   ```markdown
   # CONTEXT.md
   - **Project Name**: [Tên dự án]
   - **Stack**: [Ví dụ: React + TypeScript + Vite]
   - **Entry Point**: [Ví dụ: src/main.tsx]
   - **Main Goal**: [Mô tả ngắn gọn về mục tiêu dự án]
   ```
2. Cài đặt pre-commit hook (nếu máy bạn đã cài sẵn `pre-commit` tool):
   ```bash
   pre-commit install
   ```

---

## 🛡️ Bộ Cấu Hình Chất Lượng Mẫu (Starter Configs)

Dự án này đóng gói sẵn các file cấu hình linter/formatter chuẩn doanh nghiệp để giữ cho code luôn nhất quán:
*   `eslint.config.js`: Flat config cho dự án JS/TS hiện đại.
*   `.prettierrc.json`: Quy tắc định dạng khoảng trắng và dấu câu tiêu chuẩn.
*   `ruff.toml`: Linter và formatter siêu tốc dành cho Python.
*   `.golangci.yml`: Bộ quy chuẩn kiểm tra lỗi và bảo mật cho Go.
*   `rustfmt.toml`: Định dạng mã nguồn Rust tiêu chuẩn.
*   `.shellcheckrc`: Ngăn chặn các lỗi bảo mật và cú pháp thường gặp khi viết script Bash.
*   `pint.json`: Công cụ tối ưu hóa định dạng PSR-12 cho PHP/Laravel.

---

## 🤖 Hướng Dẫn Kích Hoạt Agent

Khi bắt đầu làm việc trong workspace này, hãy đính kèm câu lệnh sau vào lời nhắc (Prompt) đầu tiên của bạn để AI Agent tự động load luật:

> *"Hãy đọc CONTEXT.md và mục §0 của AGENTS.md để hiểu bối cảnh dự án, xác định stack và tự động load các file quy chuẩn tương ứng trước khi tiến hành thực hiện yêu cầu."*
