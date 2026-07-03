TMP_DIR=$(mktemp -d) && \
trap 'rm -rf "$TMP_DIR"' EXIT && \
cp -r . "$TMP_DIR/app" && \
cd "$TMP_DIR/app" && \
docker build -t temp-image . && \
docker run --rm -p 7000:7000 temp-image