#!/bin/bash
# Generates the readout assets in output/ (beside the data files of ../generate.sh, not removed), from any
# directory, with rest-for-physics-toolkit in the environment (its thisREST.sh sourced):
#   readouts/generate.sh
# - <project>.root: all the readouts of each readouts/<project>/<project>.yaml (every readout section, e.g. the
#   planes of a detector), generated with REST_Detector_GenerateReadouts from the directory of the YAML (its
#   decoding files are relative to it), with the overlaps checked; decoding "nominal_decoding".
# - <readout name>_fibres.xml: for a fibre readout, the placements of its fibres (an entity of a GDML,
#   TRestFibreReadout::WriteGDMLPlacements).
set -euo pipefail

root=$(cd "$(dirname "$0")" && pwd)
out="$(dirname "$root")/output"
mkdir -p "$out"

for yaml in "$root"/*/*.yaml; do
    name=$(basename "$yaml" .yaml)
    echo "== $name"
    # -e and gSystem->Exit: the exit code is the value of the macro (a bare call is not run by restRoot)
    call="REST_Detector_GenerateReadouts(\"$name.yaml\", \"$out/$name.root\", \"nominal_decoding\", true)"
    (cd "$(dirname "$yaml")" && restRoot -b -q -e "gSystem->Exit($call);")
done

echo "Assets in $out:"
ls -l "$out"
