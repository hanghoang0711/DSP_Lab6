# Digital Signal Processing - Lab #6 (HK261)

**Trường Đại học Bách khoa - ĐHQG TP.HCM**  
**Khoa Khoa học và Kỹ thuật Máy tính**  
**Môn học:** Xử lý tín hiệu số (Digital Signal Processing)  
**Chuyên đề:** Phân tích tín hiệu và hệ thống trong miền tần số (Fourier Transform & Scilab)

---

## 📁 Cấu trúc thư mục

```text
├── Code/
│   ├── lab6_ex3.sci               # Vẽ phổ biên độ và phổ pha Bài tập 3
│   ├── lab6_ex4.sci               # Vẽ phổ biên độ và phổ pha đáp ứng tần số H(w) Bài tập 4
│   ├── lab6_ex5.sci               # Kiểm chứng y[n] và vẽ phổ đầu ra Y(w) Bài tập 5
│   └── lab6_additional_plots.sci  # Vẽ đồ thị và kiểm chứng các bài tập bổ sung 4.1 - 4.11
│
├── Console/
│   ├── lab6_ex3_console.txt       # Log kết quả Console Bài 3
│   ├── lab6_ex4_console.txt       # Log kết quả Console Bài 4
│   ├── lab6_ex5_console.txt       # Log kết quả Console Bài 5
│   └── lab6_additional_console.txt # Log kết quả Console Bài tập bổ sung
│
├── Images/
│   ├── lab6_ex3_spectra.png       # Phổ biên độ & phổ pha Bài tập 3
│   ├── lab6_ex4_spectra.png       # Phổ biên độ & phổ pha H(w) Bài tập 4
│   ├── lab6_ex5_spectra.png       # Phổ biên độ & phổ pha Y(w) Bài tập 5
│   ├── lab6_4_1_psd.png           # Mật độ phổ công suất Bài 4.1(c)
│   ├── lab6_4_2_spectra.png       # Phổ biên độ & phổ pha Bài 4.2(a, b)
│   ├── lab6_4_3_spectra.png       # Phổ biên độ & phổ pha Bài 4.3(a)
│   ├── lab6_4_4_signal_spectra.png # Tín hiệu x[n], phổ biên độ & pha Bài 4.4(a)
│   ├── lab6_4_5_psd.png           # Phổ mật độ công suất Bài 4.5(a)
│   ├── lab6_4_9_spectra.png       # Phổ biên độ & pha Bài 4.9(a, f, g)
│   └── lab6_4_11_signal.png       # Phần thực và phần ảo tín hiệu y[n] Bài 4.11
│
└── README.md
```

---

## 🚀 Hướng dẫn chạy trong Scilab

1. Mở phần mềm **Scilab** và chọn *Working Directory* là thư mục gốc của repository.
2. Chạy từng kịch bản `.sci` bằng lệnh `exec`:
   ```scilab
   exec('Code/lab6_ex3.sci');
   exec('Code/lab6_ex4.sci');
   exec('Code/lab6_ex5.sci');
   exec('Code/lab6_additional_plots.sci');
   ```
3. Các hình ảnh đồ thị kết quả sẽ được lưu tự động vào thư mục `Images/`.
