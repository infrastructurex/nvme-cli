docker buildx build --platform=linux/amd64 --build-arg ARCH=x64 --build-arg TAG=dev --progress=plain --output type=local,dest=build/x64 .
docker run --rm --privileged -v x:\workspaces\nvme-cli\build\x64\nvme-cli.tar.gz:/nvme-cli.tar.gz alpine sh -c "tar xzf /nvme-cli.tar.gz && /usr/sbin/nvme"
