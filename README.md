# NTN_Emergency_Connectivity
# Satellite Emergency Connectivity for Hill Regions

A MATLAB simulation that tests whether a low-Earth-orbit (LEO) satellite network can keep a remote hill village connected when ground towers fail. The case study is Joshimath, a town in Uttarakhand, India.

## Results

Coverage over 6 hours, using a 10° minimum elevation angle:

| Constellation | Coverage | Outages | Longest outage |
|---|---|---|---|
| 1 satellite | 2.2%* | 1 pass | 7 min |
| 24 satellites (6 planes × 4) | 22.7% | 13 | 59 min |
| 36 satellites (6 planes × 6) | 54.8% | 25 | 47 min |
| 72 satellites (12 planes × 6) | 95.8% | 9 | 2 min |

*Measured with a 0° mask, so not directly comparable.

With rain fade (72 satellites, 10 dB fade margin):

| Rain rate | Coverage |
|---|---|
| 0 to 5 mm/h | 95.8% |
| 10 mm/h | 72.3% |
| 25 mm/h | 12.5% |

Main finding: spreading satellites across orbital planes closed the long outages far better than adding satellites within one plane.

## Requirements

- MATLAB R2026b (any recent release should work)
- Satellite Communications Toolbox
- 5G Toolbox

## Files

| File | Purpose |
|---|---|
| `ntn_setup.m` | Checks the environment and toolboxes |
| `ntn_scenario.m` | Single-satellite pass analysis, elevation and delay plots |
| `ntn_constellation.m` | Builds a 24-satellite constellation and counts passes |
| `ntn_coverage.m` | Combined coverage, outage list and timeline plot |
| `rain_fade.m` | Simplified rain attenuation table (ITU-R P.838 power law) |
| `rain_coverage.m` | Coverage under rain fade for a 10 dB margin |
| `rain_plot.m` | Bar chart of coverage vs rain rate |

## How to run

1. Open MATLAB and set the current folder to this repository.
2. Run the scripts in the order listed above.

## Limitations

This is an idealized model:
- One ground station at Joshimath
- A single altitude (550 km) and inclination (53°), with Walker-style plane spacing
- Rain loss uses a power-law estimate at an assumed 20 GHz, not the full ITU-R P.618 procedure
- The fade margin (10 dB) is an assumption
- No atmospheric gas loss, scintillation, interference, or real satellite-network constraints

## Next steps

- Model rain attenuation with the full ITU-R P.618 procedure
- Vary the fade margin and ground-station elevation mask
- Add a hybrid terrestrial and satellite handover

## Acknowledgements

Based on exercises from the 5G/6G & NTN workshop at E&ICT Academy, IIT Roorkee, with MathWorks.
