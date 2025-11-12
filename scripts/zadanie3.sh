#!/bin/bash


DIRECTORY=${1:-}

if [[ ! -d "$DIRECTORY" ]]; then
    echo "Taki katalog nie istnieje" >&2
    exit 2
fi

date "+%F %T"

if [[ -d $DIRECTORY ]]; then
    du -sh $DIRECTORY/* | sort -h | tail -5 
fi


