% Step 12: Combined coverage with a 10 degree elevation mask
startTime  = datetime(2026,12,22,0,0,0);
stopTime   = startTime + hours(6);
sampleTime = 60;
minElev    = 10;   % degrees

sc = satelliteScenario(startTime, stopTime, sampleTime);
gs = groundStation(sc, 30.5560, 79.5650, 'Name', 'Joshimath');

earthRadius  = 6371e3;
altitude     = 550e3;
numPlanes    = 12;
satsPerPlane = 6;

for p = 0:numPlanes-1
    raan = p * 360 / numPlanes;
    for s = 0:satsPerPlane-1
        ta = s * 360 / satsPerPlane;
        satellite(sc, earthRadius + altitude, 0, 53, raan, 0, ta);
    end
end

% Check every satellite at each time step
t = sc.StartTime + seconds(0:sampleTime:seconds(stopTime - startTime));
anyVisible = false(size(t));
for k = 1:numel(sc.Satellites)
    [~, el] = aer(gs, sc.Satellites(k));
    anyVisible = anyVisible | (el >= minElev);
end

coveragePct = 100 * sum(anyVisible) / numel(anyVisible);
fprintf('Combined coverage (elev >= %d deg): %.1f %%\n', minElev, coveragePct);

% Step 13: Find outage gaps
noCover  = ~anyVisible;
d        = diff([0 noCover 0]);
gapStart = find(d == 1);
gapEnd   = find(d == -1) - 1;
gapMin   = (gapEnd - gapStart + 1) * sampleTime / 60;   % minutes per gap

fprintf('Number of outages: %d\n', numel(gapMin));
fprintf('Longest outage: %.0f min\n', max(gapMin));

% Step 14: Coverage timeline plot
figure;
stairs(t, double(anyVisible), 'LineWidth', 1.5);
ylim([-0.1 1.1]);
yticks([0 1]);
yticklabels({'No coverage', 'Covered'});
xlabel('Time (UTC)');
title('Joshimath coverage: 72-satellite LEO constellation (12 planes x 6) (elevation >= 10 deg)');
grid on;

% Step 15: List each outage with its start time and length
for k = 1:numel(gapMin)
    fprintf('Outage %d starts %s, lasts %d min\n', k, ...
        char(string(t(gapStart(k)), 'HH:mm')), gapMin(k));
end