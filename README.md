# Cosmetics Project
NetBeans project for Quản Lý Bán Mỹ Phẩm

---

## Database
File database: `db/mystore.sql`

### 1. Import bằng MySQL command-line

1. Tạo database (nếu chưa có):
```sql
CREATE DATABASE mystore;
Import dữ liệu từ file SQL:
mysql -u root -p mystore < db/mystore.sql

2. Import bằng MySQL Workbench
- Mở MySQL Workbench → Server → Data Import.
- Chọn Import from Self-Contained File → chọn file db/mystore.sql.
- Chọn target schema mystore và tick Dump Structure and Data.
- Click Start Import.

3. Cấu hình kết nối database
- Mở file cấu hình DB (ví dụ src/resources/db.properties hoặc DBConnection.java) và chỉnh thông tin:
db.url=jdbc:mysql://localhost:3306/mystore?useSSL=false&serverTimezone=UTC
db.user=root
db.password=YOUR_PASSWORD_HERE

4. Run project
- Mở project trong NetBeans.
- Clean and Build → Run.
- Truy cập: http://localhost:8080/Cosmetics/Login.jsp
- login với account mẫu

## Contributing / Git

Để cập nhật project lên GitHub:

```bash
git add .
git commit -m "Initial commit with README and project files"
git push origin main
