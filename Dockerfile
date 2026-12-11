# Miner-Image fuer gpu-mining-rental: KRig (Pearl/pearlhash) vorinstalliert, damit gemietete GPUs beim Start
# nicht erst ~120 MB herunterladen muessen. Enthaelt nur oeffentliche Software - keine Wallet-/Konto-Daten.
# Version und SHA256 stammen aus dem GitHub-Release (digest) und werden beim Bauen geprueft.
FROM nvidia/cuda:12.8.1-base-ubuntu22.04

ARG KRIG_VERSION=1.8.2
ARG KRIG_SHA256=7a104c3dba3a41b9787fc43413f0cedaae78dab4284ab856633821161634c01d

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl wget \
    && rm -rf /var/lib/apt/lists/* \
    && curl -fsSL --retry 5 -o /tmp/krig.tgz \
       "https://github.com/kryptex/krig-miner/releases/download/v${KRIG_VERSION}/krig-miner-${KRIG_VERSION}-linux-x64.tar.gz" \
    && echo "${KRIG_SHA256}  /tmp/krig.tgz" | sha256sum -c - \
    && mkdir -p "/opt/preinstalled/krig-${KRIG_VERSION}" \
    && tar xzf /tmp/krig.tgz -C "/opt/preinstalled/krig-${KRIG_VERSION}" \
    && chmod +x "/opt/preinstalled/krig-${KRIG_VERSION}/krig-miner" \
    && rm /tmp/krig.tgz

LABEL org.opencontainers.image.source="https://github.com/noizecrypto/gmr-miner" \
      org.opencontainers.image.description="CUDA base image with KRig (Pearl miner) preinstalled for gpu-mining-rental"
