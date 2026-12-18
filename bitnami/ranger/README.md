# Bitnami Secure Image for Apache Ranger

## What is Apache Ranger?

> Apache Ranger provides centralized, fine-grained authorization and auditing for data platforms. Ranger Admin hosts the policy web UI and REST API that the plugins running in protected services use to fetch policies.

[Overview of Apache Ranger](https://ranger.apache.org)

Trademarks: This software listing is packaged by Bitnami. The respective trademarks mentioned in the offering are owned by the respective companies, and use of them does not imply any affiliation or endorsement.

This container image is only available under the [Bitnami Secure Images initiative](https://news.broadcom.com/app-dev/broadcom-introduces-bitnami-secure-images-for-production-ready-containerized-applications).

## Before you start

The image needs a PostgreSQL database. On first start it creates its database, user and schema through the database administrator account, so set `RANGER_DATABASE_HOST` and `RANGER_DATABASE_ROOT_PASSWORD`, together with the passwords of the Ranger users (`RANGER_ADMIN_PASSWORD`, `RANGER_KEYADMIN_PASSWORD`, `RANGER_USERSYNC_PASSWORD` and `RANGER_TAGSYNC_PASSWORD`).
