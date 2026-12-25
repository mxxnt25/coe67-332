// 67115998 จุฑาภรณ์ ซังเรือง · COE67-332 Quiz W6 บันทึกการอ่าน
/// Personal settings: every student gets different validation limits.
const studentId = '67115998';

int _digit(int fromEnd) =>
    int.parse(studentId[studentId.length - 1 - fromEnd]);

/// Minimum title length after trim: 3, 4 or 5.
final int minTitle = 3 + _digit(0) % 3;

/// Maximum number of pages: 300, 400, 500, 600 or 700.
final int maxPages = 300 + 100 * (_digit(1) % 5);
