# Bitnami Secure Image for Apache Ranger Tagsync

## What is Apache Ranger Tagsync?

> Apache Ranger Tagsync synchronizes tags, for example from Apache Atlas or a file, into Ranger Admin, so policies can be based on data classifications.

[Overview of Apache Ranger Tagsync](https://ranger.apache.org)

Trademarks: This software listing is packaged by Bitnami. The respective trademarks mentioned in the offering are owned by the respective companies, and use of them does not imply any affiliation or endorsement.

This container image is only available under the [Bitnami Secure Images initiative](https://news.broadcom.com/app-dev/broadcom-introduces-bitnami-secure-images-for-production-ready-containerized-applications).

## Before you start

The image needs a running Ranger Admin. Set `RANGER_TAGSYNC_POLICYMGR_URL` to its URL and `RANGER_TAGSYNC_PASSWORD` to the password of the `rangertagsync` user of Ranger Admin. Choose where the tags come from with `RANGER_TAGSYNC_SOURCE` (`file`, `atlasrest` or `atlas`).
