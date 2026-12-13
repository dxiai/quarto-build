#!/usr/bin/bash

# CRED_FILE=credentials
CRED_FILE=/config/gitcredentials

COMMAND=$1

if [[ -z ${COMMAND} ]]
then
    # echo "missing command" 1>&2 
    exit 1
fi

case $COMMAND in
    get)
        ;;
    *)
        exit 0
        ;;
esac

PROTO=https
USER=
HOST= 

while IFS= read -r line; do
    # echo "got $line" 1>&2
    lKEY=$(echo ${line} | cut -d= -f1)
    lVAL=$(echo ${line} | cut -d= -f2)

   case ${lKEY} in 
       protocol)
           if [[ ! ${lVAL} = "https" ]]
           then
               exit 0
           fi
           ;;
       username)
           USER=${lVAL}
           ;;
       host)
           HOST=${lVAL}
           ;;
        *)
           ;;
   esac
done 

if [[ -z ${USER} ]]
then
    SRESULT=$(grep -P "${PROTO}://.*:.*@${HOST}" ${CRED_FILE})
else 
    SRESULT=$(grep -P "${PROTO}://${USER}:.*@${HOST}" ${CRED_FILE})
fi

if [[ -z ${SRESULT} ]]
then
    exit 0
fi

# echo "got $SRESULT" 1>&2

USER=$(echo ${SRESULT} | cut -d: -f2 | tr -d /)
PASSWD=$(echo ${SRESULT} | cut -d: -f3 | cut -d@ -f1)

echo "protocol=${PROTO}"
echo "host=${HOST}"
echo "username=${USER}"
echo "password=${PASSWD}"

