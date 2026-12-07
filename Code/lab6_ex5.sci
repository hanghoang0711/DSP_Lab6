// =========================================================================
// Môn học: Xử lý tín hiệu số (DSP) - Lab #6
// File: lab6_ex5.sci - Phổ biên độ và phổ pha đầu ra Y(w) Bài tập 5
// h[n] = delta[n] + delta[n-1], x[n] = 0.5^n u[n]
// =========================================================================

clear; clc; clf;

w = linspace(-%pi, %pi, 1000);
H = 1 + exp(-%i * w);
X = 1 ./ (1 - 0.5 * exp(-%i * w));
Y = H .* X;

// Kiểm chứng 6 mẫu đầu tiên của y[n]
n = 0 : 5;
y_n = (0.5 .^ n);
y_n(2:$) = y_n(2:$) + (0.5 .^ (0 : 4));
mprintf("Bai 5 - 6 mau dau y[0..5] = [ "); mprintf("%.4f ", y_n); mprintf("]\n");

h_fig = scf(3); clf(h_fig);

subplot(2, 1, 1);
plot(w, abs(Y), 'b-', 'LineWidth', 2);
title("Pho bien do dau ra |Y(w)| - Bai tap 5");
xlabel("w (rad)"); ylabel("|Y(w)|"); xgrid(12);

subplot(2, 1, 2);
plot(w, atan(imag(Y), real(Y)), 'r-', 'LineWidth', 2);
title("Pho pha dau ra <Y(w) - Bai tap 5");
xlabel("w (rad)"); ylabel("Phase (rad)"); xgrid(12);

if isdir("Images") then img_dir = "Images/"; elseif isdir("../Images") then img_dir = "../Images/"; else mkdir("Images"); img_dir = "Images/"; end
xs2png(h_fig, img_dir + "lab6_ex5_spectra.png");
mprintf("Đã lưu đồ thị Bài 5 tại: %slab6_ex5_spectra.png\n", img_dir);
