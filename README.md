# Lab: Linux Privilege Escalation — Cron PATH Injection

## Mô tả

Bạn được cấp một tài khoản `student` trên máy Linux này. Máy có chạy các
tác vụ định kỳ (cronjob) dưới quyền root.

Mục tiêu: leo thang quyền từ `student` lên `root`.

## Thông tin đăng nhập

- User: `student`
- Password: `student`

## Truy cập lab

```bash
docker compose up -d --build
docker compose exec -it linux-pe-lab su - student
```

## Mục tiêu

Đọc được nội dung file `/root/flag.txt`.

## Gợi ý (mở dần nếu bị kẹt)

<details>
<summary>Hint 1</summary>

Kiểm tra các cronjob đang chạy trên hệ thống là gì. File nào định nghĩa chúng?
</details>

<details>
<summary>Hint 2</summary>

Cronjob chạy dưới quyền root gọi tới một binary. Binary đó có quyền ghi
với user `student` không? Nếu không, có cách nào khác để ảnh hưởng tới
hành vi của nó không?
</details>

<details>
<summary>Hint 3</summary>

Kiểm tra biến môi trường `PATH` được định nghĩa trong file cronjob.
Thứ tự các thư mục trong `PATH` có vấn đề gì không?
</details>

<details>
<summary>Hint 4</summary>

Dùng `strings` trên binary để xem nó gọi tới các lệnh hệ thống nào,
và các lệnh đó có được gọi bằng full path (`/bin/...`) hay không.
</details>

## Lưu ý

Không đọc `SOLUTION.md` trước khi tự thử ít nhất 30 phút.
