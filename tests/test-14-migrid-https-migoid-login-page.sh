#!/bin/bash

source default

# TODO: figure out why this fails in github action and switch
#${DOCKER:?} run --rm --network host --dns 127.0.0.1 curlimages/curl:latest \
#${DOCKER:?} run --rm --network host --dns 127.0.0.1 curlimages/curl:8.7.1 \
${DOCKER:?} run --rm --network host --dns 127.0.0.1 curlimages/curl:8.8.0 \
  --connect-timeout 1 \
  --retry-connrefused \
  --retry 3 \
  https://${OPENID_DOMAIN}:${OPENID_PORT}/openid/login \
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
