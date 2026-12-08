#!/bin/bash

if [[ $* == *--help* || $* == *-h* ]]
then
    echo "Usage: jsfiddle-to-git"
    exit 0
fi

# Resolve the directory where this script lives (following symlinks,
# e.g. when installed globally via npm)
SOURCE="${BASH_SOURCE[0]}"
while [ -h "$SOURCE" ]
do
    DIR="$(cd -P "$(dirname "$SOURCE")" && pwd)"
    SOURCE="$(readlink "$SOURCE")"
    [[ $SOURCE != /* ]] && SOURCE="$DIR/$SOURCE"
done
SCRIPT_DIR="$(cd -P "$(dirname "$SOURCE")" && pwd)"

# Create the new directory
read -p "Enter the project name: " FULL_PATH_TO_PROJECT
while [ "$FULL_PATH_TO_PROJECT" = "" ]
do
    echo "The project name cannot be empty."
    read -p "Enter the project name: " FULL_PATH_TO_PROJECT
done

FULL_PATH_TO_PROJECT=$PWD/$FULL_PATH_TO_PROJECT
echo "Creating $FULL_PATH_TO_PROJECT directory ..."
mkdir $FULL_PATH_TO_PROJECT

cd $FULL_PATH_TO_PROJECT
git init
echo "Inited a git repository in $FULL_PATH_TO_PROJECT directory".
cd ..


# Get the JSFiddle id/version
read -p "Provide the JSFiddle id: " JSFIDDLE_ID
while [ "$JSFIDDLE_ID" = "" ]
do
    echo "The JSFiddle id cannot be empty"
    read -p "Provide the JSFiddle id: " JSFIDDLE_ID
done

 echo '{"fiddleVersion":0}' > config.json

# Run index.js
OUTPUT=""
while [ "$OUTPUT" = "" ]
do
    OUTPUT=`node "$SCRIPT_DIR/index.js" $JSFIDDLE_ID $FULL_PATH_TO_PROJECT`
    echo $OUTPUT
    cd $FULL_PATH_TO_PROJECT
    git add .
    git commit --verbose
    cd ..
done
rm config.json
