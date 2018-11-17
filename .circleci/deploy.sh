#!/usr/bin/bash
VERSION=$(cat VERSION)
if [[ ! -z `git diff --name-only HEAD~ | grep ^VERSION$` ]]; then 
    echo "Releasing ${VERSION} on Github"
    ./gradlew --info deploy
    ghr -t ${GITHUB_TOKEN} -u ${CIRCLE_PROJECT_USERNAME} -r ${CIRCLE_PROJECT_REPONAME} -c ${CIRCLE_SHA1} -delete ${VERSION} ./build/distributions
else
    echo "Skipping release as VERSION has not changed"
fi
