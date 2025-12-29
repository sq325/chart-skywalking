#!/bin/bash

export SKYWALKING_RELEASE_VERSION=4.7.0  # change the release version according to your need
export SKYWALKING_RELEASE_NAME=skywalking  # change the release name according to your scenario
export SKYWALKING_RELEASE_NAMESPACE=skywalking  # change the namespace to where you want to install SkyWalking



COMMAND=$1

case $COMMAND in
  "install")
    helm install "${SKYWALKING_RELEASE_NAME}" \
      ./ \
      --version "${SKYWALKING_RELEASE_VERSION}" \
      -n "${SKYWALKING_RELEASE_NAMESPACE}" \
      --create-namespace \
      -f ./values-single-es.yml \
      --set oap.image.tag=10.3.0 \
      --set oap.storageType=elasticsearch \
      --set ui.image.tag=10.3.0
    ;;
  "upgrade")
    helm upgrade "${SKYWALKING_RELEASE_NAME}" \
      ./ \
      --version "${SKYWALKING_RELEASE_VERSION}" \
      -n "${SKYWALKING_RELEASE_NAMESPACE}" \
      --create-namespace \
      -f ./values-single-es.yml \
      --set oap.image.tag=10.3.0 \
      --set oap.storageType=elasticsearch \
      --set ui.image.tag=10.3.0
    ;;
  "template")
    helm template "${SKYWALKING_RELEASE_NAME}" \
      ./ \
      --version "${SKYWALKING_RELEASE_VERSION}" \
      -n "${SKYWALKING_RELEASE_NAMESPACE}" \
      --create-namespace \
      -f ./values-single-es.yml \
      --set oap.image.tag=10.3.0 \
      --set oap.storageType=elasticsearch \
      --set ui.image.tag=10.3.0
    ;;
  *)
    echo "Usage: $0 {install|upgrade|template}"
    exit 1
    ;;
esac