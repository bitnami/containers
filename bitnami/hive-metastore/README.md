# Bitnami Secure Image for Apache Hive Metastore

## What is Apache Hive Metastore?

> Apache Hive Metastore is a service that stores table definitions and data locations for data lakes. Query engines such as Trino, Starburst, Spark and Flink ask it where data lives and what columns it has.

[Overview of Apache Hive Metastore](https://hive.apache.org/)

Trademarks: This software listing is packaged by Bitnami. The respective trademarks mentioned in the offering are owned by the respective companies, and use of them does not imply any affiliation or endorsement.

This container image is only available under the [Bitnami Secure Images initiative](https://news.broadcom.com/app-dev/broadcom-introduces-bitnami-secure-images-for-production-ready-containerized-applications).

## Before you start

The image does not include a JDBC driver for the metastore database (Oracle, PostgreSQL or MySQL). Add the driver jar to the `/opt/bitnami/hive-metastore/extra-lib` folder, for example by mounting a volume that contains it.
