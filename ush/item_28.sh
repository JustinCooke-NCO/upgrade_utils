#!/bin/bash

#Leigh Orf <leigh.orf@noaa.gov>
#Purpose: To count the number of GOTOs in the sorc directory
#Usage: item_28.sh [package_directory]

PACKAGE_DIR="$1"

SORC_DIR=${PACKAGE_DIR}/sorc

find $SORC_DIR -iname '*.f' -o -iname '*.f90' -o -iname '*.f95' | xargs grep -i "goto" | wc -l
