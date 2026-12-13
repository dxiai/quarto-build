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
    preview)
        PARAMETERS="--port 5481 --host 0.0.0.0 --no-browser"
         ;;
    serve)
        PARAMETERS="--port 5481 --host 0.0.0.0"
        ;;
    publish)
        # check if gitconfig and gitcredentials exist
        if [[ ! -f /etc/gitconfig ]]
        then
            echo "ERROR: /etc/gitconfig is missing. Mount your git config to the container."
            exit 1
        elif [[ ! -f /etc/gitcredentials ]]
        then
            echo "ERROR: /etc/gitcredentials is missing. Mount your credentials file to the container."
            exit 1
        elif (( $(cat /etc/gitcredentials | wc -l) == 0 ))
        then
            echo "ERROR: /etc/gitcredentials is empty."
            exit 1
        fi

        GC_HAS_CREDS=$(grep credentials /etc/gitconfig)
        if [[ -z ${GC_HAS_CREDS} ]]
        then 
            # add credentials section to gitconfig
            (
            cat <<EOF
[credentials]
    helper =
    helper = !/opt/quarto/bin/git-helper.sh
EOF
            ) >> /etc/gitconfig
        fi
        ;;
    *)
        ;;
esac

exec /opt/quarto/bin/quarto "${COMMAND}" ${PARAMETERS} $@

