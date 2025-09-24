#!/bin/bash

#Description : write N regions with the highest scores in a file, and the liste of their chromosomes in a second file
#Usage : bash highest_score_regions_extraction.sh <BED file> <number of regions)

#Sort to have highest scores first, then select the first N lines and redirect
sort -k5 -n -r "$1" | head -n "$2" > "$2"_highest_score_"$1".txt

#Find the regions of interest in BED file, cut the column with chromosomes annotation and redirect
cut -f1 ""$2"_highest_score_"$1".txt" > chromosomes_"$2"_highest_score_"$1".txt