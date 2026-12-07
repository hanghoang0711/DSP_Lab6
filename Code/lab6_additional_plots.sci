// =========================================================================
// Môn học: Xử lý tín hiệu số (DSP) - Lab #6
// File: lab6_additional_plots.sci - Vẽ đồ thị các bài tập bổ sung 4.1 - 4.11
// =========================================================================

clear; clc; clf;

if isdir("Images") then img_dir = "Images/"; elseif isdir("../Images") then img_dir = "../Images/"; else mkdir("Images"); img_dir = "Images/"; end

// --- 1. Bài 4.1(c): Mật độ phổ công suất |c_k|^2 (A = 1) ---
ks = -5 : 5;
psd41 = (2 ./ (%pi * (1 - 4 * ks.^2))).^2;
f1 = scf(4); clf(f1);
plot2d3(ks, psd41); plot(ks, psd41, 'go');
title("Bai 4.1(c): Mat do pho cong suat |c_k|^2 (A = 1)");
xlabel("k"); ylabel("|c_k|^2"); xgrid(12);
xs2png(f1, img_dir + "lab6_4_1_psd.png");

// --- 2. Bài 4.4: Tín hiệu tuần hoàn x[n] và hệ số Fourier c_k ---
x44 = [3, 2, 1, 0, 1, 2];
c44 = fft(x44) / 6;
mprintf("Bai 4.4 c_k = [ "); mprintf("%.4f ", real(c44)); mprintf("]\n");
mprintf("Bai 4.4 Parseval: P_time = %.4f, P_freq = %.4f\n", mean(x44.^2), sum(abs(c44).^2));

// --- 3. Bài 4.5: Phổ mật độ công suất |c_k|^2 (N = 8) ---
k45 = 0 : 7;
psd45 = [4, 1, 0.25, 0.0625, 0, 0.0625, 0.25, 1];
f2 = scf(5); clf(f2);
plot2d3(k45, psd45); plot(k45, psd45, 'bd');
title("Bai 4.5(a): Pho mat do cong suat |c_k|^2 (N = 8)");
xlabel("k"); ylabel("|c_k|^2"); xgrid(12);
xs2png(f2, img_dir + "lab6_4_5_psd.png");

// --- 4. Bài 4.9(a, f, g): Phổ biên độ và pha ---
w = linspace(-%pi, %pi, 1000);
X9a = zeros(w); for n = 0:5, X9a = X9a + exp(-%i*w*n); end
X9f = zeros(w); for n = -4:4, X9f = X9f + (2 - 0.5*n)*exp(-%i*w*n); end
X9g = -%i * (2*sin(w) + 4*sin(2*w));

f3 = scf(6); clf(f3);
subplot(3, 2, 1); plot(w, abs(X9a), 'b-'); title("4.9(a) |X(w)|"); xgrid(12);
subplot(3, 2, 2); plot(w, atan(imag(X9a), real(X9a)), 'r-'); title("4.9(a) <X(w)"); xgrid(12);
subplot(3, 2, 3); plot(w, abs(X9f), 'g-'); title("4.9(f) |X(w)|"); xgrid(12);
subplot(3, 2, 4); plot(w, atan(imag(X9f), real(X9f)), 'm-'); title("4.9(f) <X(w)"); xgrid(12);
subplot(3, 2, 5); plot(w, abs(X9g), 'c-'); title("4.9(g) |X(w)|"); xgrid(12);
subplot(3, 2, 6); plot(w, atan(imag(X9g), real(X9g)), 'k-'); title("4.9(g) <X(w)"); xgrid(12);
xs2png(f3, img_dir + "lab6_4_9_spectra.png");

// --- 5. Bài 4.11: Tín hiệu phức y[n] ---
n11 = -5 : 3;
y11_re = [0.5, 0, 1, 2, 1, 0, 0.5, 0, 0];
y11_im = [0, 0, -0.5, 0, 2, 0, -2, 0, 0.5];
f4 = scf(7); clf(f4);
subplot(2, 1, 1); plot2d3(n11, y11_re); plot(n11, y11_re, 'bo'); title("Bai 4.11: Phan thuc Re{y[n]}"); xgrid(12);
subplot(2, 1, 2); plot2d3(n11, y11_im); plot(n11, y11_im, 'rs'); title("Bai 4.11: Phan ao Im{y[n]}"); xgrid(12);
xs2png(f4, img_dir + "lab6_4_11_signal.png");

mprintf("Hoàn tất vẽ đồ thị các bài tập bổ sung Lab 6!\n");
