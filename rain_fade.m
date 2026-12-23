% Step 21: Simplified rain attenuation (ITU-R P.838 power law)
% Assumes a 20 GHz downlink
k          = 0.0915;   % dB/km per (mm/h)^alpha, approximate for 20 GHz
alpha      = 1.0;      % approximate exponent for 20 GHz
rainHeight = 3;        % km, approximate rain height for the foothills
elev       = [10 20 30 45 60];        % elevation angles (deg)
rainRates  = [5 10 25 50];            % rain rates (mm/h)

fprintf('Rain rate   Elev 10   Elev 20   Elev 30   Elev 45   Elev 60\n');
for R = rainRates
    gamma = k * R^alpha;                  % specific attenuation (dB/km)
    A = gamma * rainHeight ./ sind(elev); % slant-path attenuation (dB)
    fprintf('%4d mm/h  %8.1f  %8.1f  %8.1f  %8.1f  %8.1f\n', R, A);
end