% Step 11: 24-satellite constellation (6 planes x 4 satellites)
startTime  = datetime(2026,12,22,0,0,0);
stopTime   = startTime + hours(6);
sampleTime = 60;

sc = satelliteScenario(startTime, stopTime, sampleTime);
gs = groundStation(sc, 30.5560, 79.5650, 'Name', 'Joshimath');

earthRadius = 6371e3;
altitude    = 550e3;
numPlanes   = 6;
satsPerPlane = 4;

for p = 0:numPlanes-1
    raan = p * 360 / numPlanes;          % spread the orbital planes around Earth
    for s = 0:satsPerPlane-1
        ta = s * 360 / satsPerPlane;     % spread satellites within each plane
        satellite(sc, earthRadius + altitude, 0, 53, raan, 0, ta);
    end
end

% Count the separate passes over Joshimath
ac = access(sc.Satellites, gs);
intvls = accessIntervals(ac);
fprintf('Number of passes over 6 h: %d\n', height(intvls));

satelliteScenarioViewer(sc);