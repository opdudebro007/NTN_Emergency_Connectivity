% Step 1: Define the simulation time window
startTime  = datetime(2026,12,22,0,0,0);
stopTime   = startTime + hours(6);
sampleTime = 60;  % seconds between calculations

sc = satelliteScenario(startTime, stopTime, sampleTime);

% Step 2: Add the hill-town ground station (Joshimath, Uttarakhand)
gs = groundStation(sc, 30.5560, 79.5650, 'Name', 'Joshimath');

% Step 3: Add one LEO satellite at 550 km altitude
earthRadius = 6371e3;   % meters
altitude    = 550e3;    % meters
sat = satellite(sc, earthRadius + altitude, 0, 53, 0, 0, 0);

% Step 4: Open the 3D viewer
satelliteScenarioViewer(sc);

% Step 5: Compute when the satellite can see Joshimath
ac = access(sat, gs);
intvls = accessIntervals(ac);
disp(intvls);

% Step 6: Link geometry during the pass
[az, el, r] = aer(gs, sat);      % azimuth, elevation, range over time

t = sc.StartTime + seconds(0:sampleTime:seconds(stopTime - startTime));
visible = el >= 0;                % elevation at or above the horizon

maxElev   = max(el(visible));
maxRange  = max(r(visible))/1000;     % km
minRange  = min(r(visible))/1000;     % km
delayMs   = (minRange*1000 / 299792458) * 1000;   % one-way delay at closest pass

fprintf('Max elevation: %.1f deg\n', maxElev);
fprintf('Range: %.0f km (closest) to %.0f km (farthest)\n', minRange, maxRange);
fprintf('One-way propagation delay at closest range: %.2f ms\n', delayMs);

% Step 9: Plot elevation over time
figure;
plot(t, el, 'LineWidth', 1.5);
hold on;
yline(0, 'r--', 'Horizon');
xlabel('Time (UTC)');
ylabel('Elevation (deg)');
title('Satellite elevation as seen from Joshimath');
grid on;

% Step 10: Percentage of the 6-hour window with coverage
coveragePct = 100 * sum(visible) / numel(visible);
fprintf('Coverage over 6 h: %.1f %%\n', coveragePct);