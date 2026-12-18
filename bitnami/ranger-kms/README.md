# Bitnami Secure Image for Apache Ranger KMS

## What is Apache Ranger KMS?

> Apache Ranger KMS is the key management server of Apache Ranger: it stores encryption keys and hands them to clients, with access to each key controlled by Ranger policies.

[Overview of Apache Ranger KMS](https://ranger.apache.org)

Trademarks: This software listing is packaged by Bitnami. The respective trademarks mentioned in the offering are owned by the respective companies, and use of them does not imply any affiliation or endorsement.

This container image is only available under the [Bitnami Secure Images initiative](https://news.broadcom.com/app-dev/broadcom-introduces-bitnami-secure-images-for-production-ready-containerized-applications).

## Before you start

The image needs a running Ranger Admin with a `kms` service whose name is set in `RANGER_KMS_REPOSITORY_NAME`, because Ranger KMS authorizes every request with the policies of that service. It also needs a PostgreSQL database (`RANGER_KMS_DATABASE_HOST`) and a master key password (`RANGER_KMS_MASTER_KEY_PASSWORD`). The master key password protects every key that Ranger KMS stores; losing it makes the keys unreadable.
