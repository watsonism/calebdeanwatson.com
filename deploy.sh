#!/usr/bin/env sh
USER=root
CHOWN_USER=www-data
HOST=calebdeanwatson.com
# The directory where your web site files should go
DIR=/var/www/calebdeanwatson/ 

# Delete everything on the server that's not in the local public folder
hugo && rsync --chown=${CHOWN_USER}:${CHOWN_USER} -avz --delete public/ ${USER}@${HOST}:${DIR} 

exit 0
