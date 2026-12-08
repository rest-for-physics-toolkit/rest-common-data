# rest-common-data

Small data files of real detectors, fixed simulations and the readouts of those detectors, the inputs of the
pipeline tests of [rest-for-physics-toolkit](https://github.com/rest-for-physics-toolkit/rest-framework) (and
of its examples). They are static references: a project keeps its own data and readouts in its repository.

The data files are the assets of each release (a tag `v*`), so a test or an example reads a fixed version of
them by URL:

```
https://github.com/rest-for-physics-toolkit/rest-common-data/releases/download/<tag>/<asset>
```

rest-for-physics-toolkit downloads a URL once and keeps it in `$REST_HOME/.rest/download` (it works offline
afterwards).

Part of the shared resources of rest-for-physics-toolkit (topic `rest-common`):
[rest-common-materials](https://github.com/rest-for-physics-toolkit/rest-common-materials) (Geant4 materials),
[rest-common-transport](https://github.com/rest-for-physics-toolkit/rest-common-transport) (electron transport
tables) and data (this repository).

## Catalogue

The first events of a run (the file keeps the name of the run: the run parameters are read from it):

| Asset | Events | Detector | Format | Used by (rest-framework) |
|---|---|---|---|---|
| `Run00229_Nominal_Test_Calibration_008.root` | 300 | IAXO-D1 Micromegas (`IAXO.root`) | FEMDAQ ROOT file | `examples/FemDAQToTracks.yaml` |
| `Run03318_Calibration109Cd_TREXDM_DAQ_001.root` | 500 | TREX-DM, both planes (`TREXDM.root`), 109Cd calibration | FEMDAQ ROOT file | `examples/TREXDMToTracks.yaml` |
| `R03137_Calibration37Ar_Vm_360_Vd_100_Pr_2_Gain_0x0_Shape_0xF_Clock_0x4.root` | 1000 | TREX-DM, both planes (`TREXDM.root`), 37Ar calibration | ROOT file of feminos-daq | `libraries/raw/examples/FeminosRootToRaw.yaml` |
| `R01928_tagTest_Vm_250_Vd_160_Pr_6_Gain_0x0_Shape_0xF_Clock_0x4-068.aqs` | whole file | TREX-DM (Feminos cards, TCM mode) | `.aqs` | `libraries/raw/examples/MultiFEMINOSToRaw.yaml` |

Simulations of restG4 (whole files; fixed, so the tests check the processing and not Geant4):

| Asset | Events | Generated with | Used by (rest-framework) |
|---|---|---|---|
| `Run00010_CosmicNeutrons_IAXO.root` | 10 | `restG4 Neutrons.yaml -e 10` (rest-framework `packages/restG4/examples/13.IAXO`) | `libraries/geant4/examples/Quenching.yaml`, then `Geant4Analysis.yaml` and `libraries/connectors/examples/Geant4ToHits.yaml` |
| `Run00001_CosmicMuons_IAXO.root` | 20 | `restG4 Muons.yaml -e 20` (13.IAXO) | `libraries/connectors/examples/Geant4ToRawVeto.yaml` |
| `Run00001_Am241_calibration_AlphaCAMM.root` | 200 | `restG4 Simulation.yaml --set isotope=Am241 --set source=calibration -e 200` (AlphaCAMM repository, `simulations/`) | `libraries/connectors/examples/Geant4ToRaw.yaml`, `Geant4ToDriftHits.yaml` |

Datasets of whole runs (`TRestDataSet`, the observables needed by the dataset processes; whole files, with
enough events for the calibration fits and the training of the classifiers):

| Asset | Events | Generated with | Used by (rest-framework) |
|---|---|---|---|
| `Dataset_IAXO_D1_Run00229_Calibration.root` | 69727 | Run00229 (55Fe calibration, 8 files) with `examples/FemDAQToTracks.yaml`, then `examples/IAXODataSet.yaml` | `libraries/detector/examples/DataSetCalibration.yaml`, then `examples/DataSetLogOdds.yaml`, `DataSetTMVA.yaml` and `DataSetSignalSelection.yaml` |
| `Dataset_IAXO_D1_Run00228_Background.root` | 104555 | Run00228 (background, 14 files), as Run00229 | The same, as background |

Readouts of those detectors (`TRestDetectorReadoutManager`, decoding `nominal_decoding`), from the sources in
`readouts/` (a directory per detector: its YAML and decoding files):

| Asset | Readouts (instance names) | Description | Used by (rest-framework) |
|---|---|---|---|
| `AlphaCAMM.root` | `AlphaCAMM_Readout` | AlphaCAMM Micromegas, 256 strips per axis, pitch 0.96 mm, plane at z = 0, cathode at z = 90 mm. | `libraries/connectors/examples/Geant4ToRaw.yaml`, `Geant4ToDriftHits.yaml` |
| `TREXDM.root` | `TREXDM_Plane0_Readout`, `TREXDM_Plane1_Readout` | TREX-DM MM4S Micromegas (September 2022, v5), two planes: at z = 160.4 mm (DAQ channels 2-573) and at z = -160.4 mm (578-1149), 256 strips per axis, pitch 0.96 mm, cathode at z = 0 (from the legacy [trexdm-readouts](https://github.com/rest-for-physics/trexdm-readouts) `readoutsMM4S_2MM_v5.root`, with the DAQ channel of the Y strip 1 corrected: an error of the MM4S spreadsheet gave it that of the Y strip 29). | `examples/TREXDMToTracks.yaml`, `libraries/raw/examples/FeminosRootToRaw.yaml` |
| `IAXO.root` | `IAXO_D1_Readout`, `IAXO_D1_Vetoes` | IAXO-D1 in the IAXOLab. `IAXO_D1_Readout`: the Micromegas, 120 strips per axis, pitch 0.5 mm, rotated 45 degrees, plane at z = -15 mm with a 30 mm drift volume. `IAXO_D1_Vetoes`: the vetoes (`TRestGDMLReadout`), a channel per scintillator read at its light guide, from `geometry/setup.gdml` of [juanangp/IAXO](https://github.com/juanangp/IAXO) at a fixed commit (read by URL); the 51 vetoes read. | `examples/FemDAQToTracks.yaml`, `libraries/detector/examples/SignalToHits.yaml`, `SignalRecovery.yaml`, `ReadoutManager.yaml`, `libraries/connectors/examples/RawToHits.yaml`, `DAQViewer.yaml` |
| `LiquidO.root`, `LiquidO_Readout_fibres.xml` | `LiquidO_Readout` | LiquidO fibres (dummy identity decoding): a 1500 mm box from z = 0 crossed by fibres along Y (channels 0-5624) and along X (5625-11249), pitch 20 mm, alternated layers 10 mm apart. `LiquidO_Readout_fibres.xml`: the placements of the fibres, an entity of a GDML. | Not used yet |

```yaml
readouts:
  class: "TRestDetectorReadoutManager"
  readouts:
    - {instanceName: "AlphaCAMM_Readout", decodingName: "nominal_decoding",
       inputFileName: "https://github.com/rest-for-physics-toolkit/rest-common-data/releases/download/v1.3/AlphaCAMM.root"}
```

They came from rest-common-readouts (release v1.2, archived): the readouts of the projects are now in their
repositories ([juanangp/IAXO](https://github.com/juanangp/IAXO), [juanangp/AlphaCAMM](https://github.com/juanangp/AlphaCAMM),
[juanangp/rest-LO](https://github.com/juanangp/rest-LO)) and change with them; these stay fixed, so the tests of
rest-framework do not follow the changes of a project.

## Generation

The original files are not in the repository. With ROOT in the environment, `./generate.sh <directory>`
writes in `output/` the first events of each ROOT file of the catalogue found in `<directory>`
(`CutFile.C`: the first entries of every tree, the other objects as they are) and copies the small files
the simulations and the datasets (generated before in `<directory>` with the commands of the catalogue).
A new file: a line in the list of `generate.sh` and a row of the catalogue.

The readouts: with rest-for-physics-toolkit in the environment (its `thisREST.sh` sourced),
`readouts/generate.sh` writes in `output/` (beside the data files) `<detector>.root` with all the readouts of
`readouts/<detector>/<detector>.yaml` (`REST_Detector_GenerateReadouts`) and `<readout name>_fibres.xml` for a
fibre readout, with the geometry overlaps checked (it fails if there is any). A new readout: a section
(`TRestMicromegasReadout`, `TRestGDMLReadout` or `TRestFibreReadout`, with a unique `name`) in the YAML of its
detector and its decoding file, and a row of the catalogue.

## Release

The assets are uploaded by hand (the original files are not available to the CI):

```
./generate.sh <directory with the original files> 2>&1 | tee generate.log
gh release create v1.0 output/* --title v1.0 --notes "Pipeline test data"
```

A new version (new or different files) is a new tag with all the assets; the tests of rest-framework read a
fixed tag. Without all the original files, from the assets of the previous release and the new files (e.g.
v1.2, the datasets added to v1.1):

```
gh release download v1.1 -D release_v1.2
cp <new files> release_v1.2/
gh release create v1.2 release_v1.2/* --title v1.2 --notes "<what is new>"
```

`output/`, `release_*/` and `generate.log` are local (ignored).
