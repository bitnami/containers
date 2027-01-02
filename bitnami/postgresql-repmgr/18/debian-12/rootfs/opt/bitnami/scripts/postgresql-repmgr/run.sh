#!/bin/bash
# Copyright Broadcom, Inc. All Rights Reserved.
# SPDX-License-Identifier: APACHE-2.0

# shellcheck disable=SC1091

set -o errexit
set -o nounset
set -o pipefail
# set -o xtrace # Uncomment this line for debugging purposes

# Load libraries
. /opt/bitnami/scripts/liblog.sh
. /opt/bitnami/scripts/libpostgresql.sh
. /opt/bitnami/scripts/librepmgr.sh

# Load PostgreSQL & repmgr environment variables
. /opt/bitnami/scripts/postgresql-env.sh

readonly repmgr_flags=("-f" "$REPMGR_CONF_FILE" "--daemonize=false")
# shellcheck disable=SC2155
readonly repmgr_cmd=$(command -v repmgrd)

postgresql_start_bg true
info "** Starting repmgrd **"

# repmgrd runs as a child of this script. The script stays as PID 1, so that it can
# shut PostgreSQL down cleanly when the container is asked to stop.
stop_services() {
    info "Stop request received, stopping repmgrd and PostgreSQL..."
    kill -TERM "$repmgr_pid" 2>/dev/null || true
    wait "$repmgr_pid" 2>/dev/null || true
    postgresql_stop || true
    exit 0
}

if am_i_root; then
    exec_as_user "$POSTGRESQL_DAEMON_USER" "$repmgr_cmd" "${repmgr_flags[@]}" &
else
    "$repmgr_cmd" "${repmgr_flags[@]}" &
fi
repmgr_pid=$!
trap stop_services TERM INT

# If repmgrd ends by itself, PostgreSQL is stopped as well and the container ends
# with the exit code of repmgrd, as it did with "exec".
status=0
wait "$repmgr_pid" || status=$?
postgresql_stop || true
exit "$status"
