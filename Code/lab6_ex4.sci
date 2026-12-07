// =========================================================================
// Môn học: Xử lý tín hiệu số (DSP) - Lab #6
// File: lab6_ex4.sci - Đáp ứng tần số H(w) của Bài tập 4
// Hệ thống: y[n] + 0.1 y[n-1] + 0.2 y[n-2] = x[n]
// =========================================================================

clear; clc; clf;

w = linspace(-%pi, %pi, 1000);
H = 1 ./ (1 + 0.1 * exp(-%i * w) + 0.2 * exp(-2 * %i * w));

h_fig = scf(2); clf(h_fig);

subplot(2, 1, 1);
plot(w, abs(H), 'g-', 'LineWidth', 2);
title("Pho bien do |H(w)| cua he thong y[n] + 0.1y[n-1] + 0.2y[n-2] = x[n]");
xlabel("w (rad)"); ylabel("|H(w)|"); xgrid(12);

subplot(2, 1, 2);
plot(w, atan(imag(H), real(H)), 'b-', 'LineWidth', 2);
title("Pho pha <H(w)");
xlabel("w (rad)"); ylabel("Phase (rad)"); xgrid(12);

if isdir("Images") then img_dir = "Images/"; elseif isdir("../Images") then img_dir = "../Images/"; else mkdir("Images"); img_dir = "Images/"; end
xs2png(h_fig, img_dir + "lab6_ex4_spectra.png");
mprintf("Đã lưu đồ thị Bài 4 tại: %slab6_ex4_spectra.png\n", img_dir);
