#!/usr/bin/env bash
# 
# weather.sh
# ----------
#
# Wrapper around a curl wttr.in to check weather
#
# Can be sourced or executed directly \
# Default weather location in `$WEATHER_LOCATION` 
# 
# ## Usage
#
# `$ weather [location]`
#
# ```bash
# # Source the library
# . ./weather.sh
#
# # Show weather at default location
# weather
#
# # Show weather at specific place
# weather Mexico City
#
# # Show verbose weather (v2.wttr.in)
# weather -v Mexico City
#
# # Show weather usage message
# weather -h
# ```
#
# # Created
# Author: Zac Royle <zacatron1234@gmail.com>
# Date: 14 July 2026
# Licence: GPLv3
#
# # Contributors
# - Zac Royle <zacatron1234@gmail.com>
# 

: "${WEATHER_LOCATION:=Manchester}"

weather-usage() {
    local usage
    read  -r -d '' usage <<-EOF
Usage: weather [-vh] [LOCATION]

Curl for weather using wttr.in

Options
    -v    Show verbose weather (v2)
    -h    Display help message
EOF
    echo "$usage"
}

urlencode() {
    # Usage: urlencode "string"
    local LC_ALL=C
    for (( i = 0; i < ${#1}; i++ )); do
        : "${1:i:1}"
        case "$_" in
            [a-zA-Z0-9.~_-])
                printf '%s' "$_"
                ;;

            *)
                printf '%%%02X' "'$_"
                ;;
        esac
    done
}

weather() {
    local version=''

    local OPTIND OPTARG flag;
    while getopts "hv" flag; do
        case "$flag" in
            v) version='v2' ;;
	    h) weather-usage; return 0 ;;
	    *) weather-usage >&2; return 3 ;;
        esac
    done

    shift $(( OPTIND - 1 ))

    local place="$*"
    place=${place:-"$WEATHER_LOCATION"}
    place=$(urlencode "$place")
    
    local err out
    {
        IFS=$'\n' read -r -d '' err;
        IFS=$'\n' read -r -d '' out;
    } < <((printf '\0%s\0' "$(curl --no-progress-meter "${version:+"$version."}wttr.in/$place")" 1>&2) 2>&1)

    if [[ "$out" == "location not found"* ]]; then
        echo "[Error] Can't find place: \"$*\"" >&2
        return 1
    elif [[ -z "$out" ]]; then
        echo "[Error] Curl failed" >&2
        echo "    $err" >&2
        return 2
    else
        echo "$out"
    fi

    return 0
}

if ! ( return 0 &>/dev/null ); then
    weather "$@"
fi
