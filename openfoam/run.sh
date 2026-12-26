#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
for N in 20 40 80; do
    rm -rf "mesh_${N}"
    cp -r baseCase "mesh_${N}"
    sed -i "s/(20 20 1)/(${N} ${N} 1)/g" "mesh_${N}/system/blockMeshDict"
    (cd "mesh_${N}" && blockMesh > log.blockMesh 2>&1 && laplacianFoam > log.laplacianFoam 2>&1)
    touch "mesh_${N}/case.foam"
done
