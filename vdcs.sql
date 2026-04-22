/*
	Bảo vệ quan điểm (vì sao NOT EXISTS tốt hơn)
	NOT IN sẽ lấy toàn bộ danh sách id trong bảng Payments (năm 2024) rồi mới so sánh
		với hệ thống 5 triệu user + rất nhiều bản ghi Payments -> phải scan và giữ một tập dữ liệu lớn -> tốn RAM + chậm
	NOT EXISTS hoạt động khác:
		Với mỗi student, hệ thống chỉ cần kiểm tra có tồn tại 1 dòng phù hợp hay không
		Nếu tìm thấy 1 dòng -> dừng luôn (short-circuit)
		Không cần quét hết bảng Payments

	=> Lợi ích
		Giảm số lần đọc dữ liệu
		Dừng sớm nên nhanh hơn nhiều khi bảng lớn
		Không bị lỗi logic khi gặp NULL (NOT IN dễ sai nếu có NULL)
	=> Với data lớn, NOT EXISTS tối ưu hơn
*/

select s.email
from Students s
where not exists (
    select 1
    from Payments p
    where p.student_id = s.student_id
    and p.payment_date between '2024-01-01' and '2024-12-31'
);