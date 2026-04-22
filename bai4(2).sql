SELECT * FROM Courses
WHERE id NOT IN (SELECT course_id FROM Enrollments);

/*
“Khám nghiệm tử thi” (Boolean Logic)
		SELECT * 
		FROM Courses
		WHERE id NOT IN (SELECT course_id FROM Enrollments);
        
        id = NULL  →  UNKNOWN (không phải TRUE/FALSE)
        3 = 1      → FALSE
		3 = 2      → FALSE
		3 = NULL   → UNKNOWN
        FALSE OR FALSE OR UNKNOWN = UNKNOWN
        NOT UNKNOWN = UNKNOWN
        Kết luận quan trọng
	Trong WHERE, chỉ có TRUE mới được giữ lại:
		TRUE → giữ
		FALSE → loại
		UNKNOWN → cũng bị loại
			Nên toàn bộ query trả về 0 dòng
			Đây là lý do Marketing “không thấy khóa học nào”
            WHERE course_id IS NOT NULL
            

*/
-- giải pháp Dùng NOT EXISTS để miễn nhiễm với NULL
SELECT *
FROM Courses c
WHERE NOT EXISTS (
    SELECT 1
    FROM Enrollments e
    WHERE e.course_id = c.id
);