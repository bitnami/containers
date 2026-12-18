# Bitnami Secure Image for Apache Ranger Usersync

## What is Apache Ranger Usersync?

> Apache Ranger Usersync synchronizes users and groups from sources such as LDAP or the operating system into Ranger Admin, so policies can refer to the same identities as the platforms they protect.

[Overview of Apache Ranger Usersync](https://ranger.apache.org)

Trademarks: This software listing is packaged by Bitnami. The respective trademarks mentioned in the offering are owned by the respective companies, and use of them does not imply any affiliation or endorsement.

This container image is only available under the [Bitnami Secure Images initiative](https://news.broadcom.com/app-dev/broadcom-introduces-bitnami-secure-images-for-production-ready-containerized-applications).

## Before you start

The image needs a running Ranger Admin. Set `RANGER_USERSYNC_POLICYMGR_URL` to its URL and `RANGER_USERSYNC_PASSWORD` to the password of the `rangerusersync` user of Ranger Admin. Choose the source of users with `RANGER_USERSYNC_SYNC_SOURCE` (`unix` or `ldap`).
