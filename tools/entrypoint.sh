#!/usr/bin/bash

COMMAND=$1

shift

# echo ${COMMAND}

export GIT_CONFIG_GLOBAL=/config/git/config
export XDG_CONFIG_HOME=/config

git config -f /config/git/config --add safe.directory /quarto

(
cat <<EOF

[credential]
    helper =
    helper = "/opt/quarto/bin/git-helper.sh"
EOF
) >> /config/git/config

if [[ -f /config/gitconfig ]]
then
    cat /config/gitconfig >> /config/git/config
fi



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
        if [[ ! -f /config/gitconfig ]]
        then
            echo "ERROR: /config/gitconfig is missing. Mount your git config to the container."
            exit 1
        elif [[ ! -f /config/gitcredentials ]]
        then
            echo "ERROR: /config/gitcredentials is missing. Mount your credentials file to the container."
            exit 1
        elif (( $(cat /config/gitcredentials | wc -l) == 0 ))
        then
            echo "ERROR: /config/gitcredentials is empty."
            exit 1
        fi
        ;;
    *)
        ;;
esac

exec /opt/quarto/bin/quarto "${COMMAND}" ${PARAMETERS} $@

