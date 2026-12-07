// =========================================================================
// Môn học: Xử lý tín hiệu số (DSP) - Lab #6
// File: lab6_ex3.sci - Vẽ phổ biên độ và phổ pha Bài tập 3
// x1[n] = 0.1^n u[n] và x2[n] = delta[n] + delta[n-1] + delta[n-2] + delta[n-3]
// =========================================================================

clear; clc; clf;

w = linspace(-%pi, %pi, 1000);

// Biến đổi Fourier rời rạc theo thời gian (DTFT)
X1 = 1 ./ (1 - 0.1 * exp(-%i * w));
X2 = 1 + exp(-%i * w) + exp(-2 * %i * w) + exp(-3 * %i * w);

h_fig = scf(1); clf(h_fig);

subplot(2, 2, 1);
plot(w, abs(X1), 'b-', 'LineWidth', 2);
title("Pho bien do |X1(w)| - x1[n] = 0.1^n u[n]");
xlabel("w (rad)"); ylabel("|X1(w)|"); xgrid(12);

subplot(2, 2, 2);
plot(w, atan(imag(X1), real(X1)), 'r-', 'LineWidth', 2);
title("Pho pha <X1(w) - x1[n] = 0.1^n u[n]");
xlabel("w (rad)"); ylabel("Phase (rad)"); xgrid(12);

subplot(2, 2, 3);
plot(w, abs(X2), 'g-', 'LineWidth', 2);
title("Pho bien do |X2(w)| - x2[n]");
xlabel("w (rad)"); ylabel("|X2(w)|"); xgrid(12);

subplot(2, 2, 4);
plot(w, atan(imag(X2), real(X2)), 'm-', 'LineWidth', 2);
title("Pho pha <X2(w) - x2[n]");
xlabel("w (rad)"); ylabel("Phase (rad)"); xgrid(12);

if isdir("Images") then img_dir = "Images/"; elseif isdir("../Images") then img_dir = "../Images/"; else mkdir("Images"); img_dir = "Images/"; end
xs2png(h_fig, img_dir + "lab6_ex3_spectra.png");
mprintf("Đã lưu đồ thị Bài 3 tại: %slab6_ex3_spectra.png\n", img_dir);
