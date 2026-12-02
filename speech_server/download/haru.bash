set -euo pipefail
. /app/download/download.bash

download \
    "https://huggingface.co/sakasegawa/Haru-4B-GGUF/resolve/main/Haru-4B-F16.gguf" \
    "base_models/Haru-4B-F16.gguf" \
    8 &

download \
    "https://huggingface.co/sakasegawa/Haru-4B-GGUF/resolve/main/Haru-4B-F16.gguf.json" \
    "base_models/Haru-4B-F16.gguf.json" \
    8 &

wait

echo "All downloads finished."
