docker buildx build --platform=linux/arm64 --build-arg ARCH=arm64 --build-arg TAG=dev --progress=plain --output type=local,dest=build/arm64 .
