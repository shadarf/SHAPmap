#!/usr/bin/env bash
# Entrypoint for SHAPmap Docker container
set -euo pipefail

echo "=========================================="
echo "  SHAPmap Visualization Workflow"
echo "=========================================="
echo ""

# Determine input directory
# Priority: 1) mounted volume (/data/input), 2) sample data (/data/sample/input)
if [ -f "/data/input/trainSet_spmat.rds" ]; then
    INPUT_DIR="/data/input"
    echo "[INFO] Using mounted input data"
elif [ -f "/data/sample/input/trainSet_spmat.rds" ]; then
    INPUT_DIR="/data/sample/input"
    echo "[INFO] Using embedded sample data"
else
    echo "[ERROR] No input data found!"
    echo "       Expected: /data/input/trainSet_spmat.rds"
    echo ""
    echo "       To use your own data, mount it at runtime:"
    echo "       docker run -v \$(pwd)/your/data:/data/input shapmap-workflow:latest"
    exit 1
fi

OUTPUT_DIR="/data/output"
echo "[INFO] Input  -> $INPUT_DIR"
echo "[INFO] Output -> $OUTPUT_DIR"
echo ""

mkdir -p "$OUTPUT_DIR"/SHAPmaps

# Run the workflow
echo "[RUNNING] Processing..."
Rscript -e "rmarkdown::render(
  '/workflow/03_SHAPmap_workflow.Rmd',
  output_dir = '$OUTPUT_DIR',
  params = list(
    input_dir  = '$INPUT_DIR',
    OUTPUT_DIR = '$OUTPUT_DIR'
  )
)"

echo ""
echo "[DONE] See outputs in: $OUTPUT_DIR/"