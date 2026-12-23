% Step 22: Coverage under rain fade (72 satellites, 10 dB fade margin)
startTime  = datetime(2026,12,22,0,0,0);
stopTime   = startTime + hours(6);
sampleTime = 60;
minElev    = 10;     % degrees
fadeMargin = 10;     % dB the link can absorb
k          = 0.0915; % dB/km per (mm/h), 20 GHz
alpha      = 1.0;
rainHeight = 3;      % km
rainRates  = [0 5 10 25];

sc = satelliteScenario(startTime, stopTime, sampleTime);
gs = groundStation(sc, 30.5560, 79.5650, 'Name', 'Joshimath');

earthRadius = 6371e3;
altitude    = 550e3;
for p = 0:11
    raan = p * 30;
    for s = 0:5
        satellite(sc, earthRadius + altitude, 0, 53, raan, 0, s * 60);
    end
end

% Elevation of every satellite at every time step
t = sc.StartTime + seconds(0:sampleTime:seconds(stopTime - startTime));
n = numel(t);
elAll = zeros(numel(sc.Satellites), n);
for kk = 1:numel(sc.Satellites)
    [~, el] = aer(gs, sc.Satellites(kk));
    elAll(kk, :) = el;
end

% Coverage for each rain rate
fprintf('Fade margin: %d dB, elevation mask: %d deg\n', fadeMargin, minElev);
for R = rainRates
    gamma   = k * R^alpha;
    covered = false(1, n);
    for kk = 1:numel(sc.Satellites)
        el = elAll(kk, :);
        A  = gamma * rainHeight ./ sind(max(el, 0.1));
        covered = covered | ((el >= minElev) & (A <= fadeMargin));
    end
    fprintf('Rain %2d mm/h: coverage %.1f %%\n', R, 100 * sum(covered) / n);
end