% Step 23: Coverage vs rain rate (values from rain_coverage run)
rainRates = [0 5 10 25];
coverage  = [95.8 95.8 72.3 12.5];

figure;
bar(rainRates, coverage);
xlabel('Rain rate (mm/h)');
ylabel('Coverage (%)');
title('Joshimath coverage under rain fade (72 satellites, 10 dB margin)');
ylim([0 100]);
grid on;