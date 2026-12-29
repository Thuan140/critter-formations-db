# Critter Formations DB (Mirror + Verified Custom Formations)

Kho dữ liệu đội hình cho **Đấu Thú Auto Form**:

- `stage-1/` → `stage-79/`: Bản sao lưu đầy đủ toàn bộ `reviewed-formations.json` từ `qaz6209031/clash-critters-formations`.
- `boss/`, `dojo/`, `goldrush/`: Đội hình Boss, Võ đường và Đãi vàng.
- `2026-10-05/`: Danh mục tham chiếu `tatari-reference.json` và bộ `reference-sprites/`.
- `custom/stage-{chapter}.json`: Đội hình thực chiến đã được AI tự tối ưu và **chiến thắng thực tế** từ tài khoản chủ app (ưu tiên áp dụng trước form Web cũ).

## Đồng bộ thêm chương mới từ Web gốc
Chạy `.\sync_upstream.ps1` để kéo các chương mới (`stage-80+`, v.v.) mà không ghi đè thư mục `custom/`.