#! /bin/bash -e

# Builds the eventuate-zookeeper image with the tag that EventuateZookeeperContainer uses, the project version,
# and then runs the tests, including LeadershipTest and EventuateZookeeperContainerTest, against it.
# With --multi-arch, it tests the multi-arch image that the build-multi-arch-image-zookeeper job pushed instead of a local build.
# Usage: build-and-test-all.sh [--multi-arch]

VERSION=$(sed -n 's/^version=//p' gradle.properties)
IMAGE=eventuateio/eventuate-zookeeper:$VERSION

if [ "$1" = "--multi-arch" ] ; then
  # shellcheck disable=SC1091
  . ./set-multi-arch-image-env-vars.sh
  docker pull "$ZOOKEEPER_MULTI_ARCH_IMAGE"
  docker tag "$ZOOKEEPER_MULTI_ARCH_IMAGE" "$IMAGE"
else
  docker build -t "$IMAGE" zookeeper
fi

./gradlew build
