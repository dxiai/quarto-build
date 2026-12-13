#!/usr/bin/bash

COMMAND=$1

shift

echo ${COMMAND}

if [[ -z ${COMMAND} ]]
then
    exec /usr/bin/bash
fi

PARAMETERS=

case ${COMMAND} in
    install | uninstall | update) 
        echo "ERROR: This is an ephermal container. The quarto installation cannot be changed."
        exit 1
        ;;
    *)
        ;;
esac

exec /opt/quarto/bin/quarto "${COMMAND}" ${PARAMETERS} $@

