#!/bin/bash

source default

${DOCKER:?} run --rm --network host --dns 127.0.0.1 curlimages/curl:latest \
  --connect-timeout 1 \
  --retry-connrefused \
  --retry 3 \
  https://${MIGOID_DOMAIN}:${PUBLIC_HTTPS_PORT}/public/index.html \
  -k \
  -s \
  -v \
  --fail \
  -o /dev/null \
  -sw 'HTTP status code: %{http_code}\n' \
  > $(basename "$0").log \
  2>&1

[[ "$?" == 0 ]] && echo -e "${GREEN}passed${ENDCOLOR}" && exit 0
echo -e "${RED}failed${ENDCOLOR}" && exit 1
