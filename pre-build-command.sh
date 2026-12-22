#!/usr/bin/env sh

set -e

OS_NAME=$(uname)
case $OS_NAME in
  Darwin*)  OS="darwin"; SHA256SUM="shasum -a 256" ;;
  Linux*)   OS="linux"; SHA256SUM="sha256sum" ;;
  *)        echo "Unexpected OS: $OS_NAME"
            exit 1
            ;;
esac

# It's defined only on macos runner and ends with an architecture
if [ -z "$ARCHFLAGS" ]; then
  ARCH=$(uname -m)
else
  ARCH=$ARCHFLAGS
fi

case $ARCH in
    *amd64)   ARCH="amd64" ;;
    *x86_64)  ARCH="amd64" ;;
    *arm64)   ARCH="arm64" ;;
    *aarch64) ARCH="arm64" ;;
esac

# Checksums are published at https://go.dev/dl/. Update them together with the version.
GO_VERSION="1.25.5"
case "${OS}-${ARCH}" in
  darwin-amd64) GO_SHA256="b69d51bce599e5381a94ce15263ae644ec84667a5ce23d58dc2e63e2c12a9f56" ;;
  darwin-arm64) GO_SHA256="bed8ebe824e3d3b27e8471d1307f803fc6ab8e1d0eb7a4ae196979bd9b801dd3" ;;
  linux-amd64)  GO_SHA256="9e9b755d63b36acf30c12a9a3fc379243714c1c6d3dd72861da637f336ebb35b" ;;
  linux-arm64)  GO_SHA256="b00b694903d126c588c378e72d3545549935d3982635ba3f7a964c9fa23fe3b9" ;;
  *)            echo "No Go checksum for ${OS}-${ARCH}"
                exit 1
                ;;
esac

GO_ARCHIVE=$(mktemp)
curl --fail --silent --show-error --location --output "$GO_ARCHIVE" "https://go.dev/dl/go${GO_VERSION}.${OS}-${ARCH}.tar.gz"
echo "${GO_SHA256}  ${GO_ARCHIVE}" | $SHA256SUM -c -
tar -xzf "$GO_ARCHIVE"
rm -f "$GO_ARCHIVE"
export PATH="$(pwd)/go/bin:$PATH"

echo "OS: $(uname -a)"
echo "GO: $(go version)"
echo "ARCH: $ARCH"
echo "PATH: $PATH"
