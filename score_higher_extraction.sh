#!/bin/bash

#Description : write N regions with the scores above a treshold in a file, and the liste of their chromosomes in a second file
#Usage : bash score_higer_extraction.sh <BED file> <score treshold)

#Sort to have highest scores first, then select the lines with a score above N and redirect
sort -k5 -n -r "$1" | awk -v SCORE="$2" '$5 > SCORE {print "\t" $0}' > score_higher_"$2"_"$1".txt

#Find the regions of interest in BED file, cut the column with chromosomes annotation and redirect
cut -f1 "score_higher_"$2"_"$1".txt" > chromosomes_score_higher_"$2"_"$1".txt