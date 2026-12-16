# shellcheck shell=bash


export MULTI_ARCH_TAG=test-build-${CIRCLE_SHA1?}
export ZOOKEEPER_MULTI_ARCH_IMAGE=eventuateio/eventuate-zookeeper:$MULTI_ARCH_TAG
