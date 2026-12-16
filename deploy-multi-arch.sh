#! /bin/bash -e

# shellcheck disable=SC1091
. ./set-multi-arch-image-env-vars.sh

echo "${DOCKER_PASSWORD?}" | docker login -u "${DOCKER_USER_ID?}" --password-stdin

./gradlew publishMultiArchContainerImages -P "multiArchTag=${MULTI_ARCH_TAG?}"
