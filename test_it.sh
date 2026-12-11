#!/bin/bash

if [[ $(uname -a|grep -i microsoft|wc -l) -gt 0 ]]; then
	./test_it-dckr.sh
	exit
fi

for TOOL in node jq; do
	if ! $TOOL --version > /dev/null 2>&1; then
		echo "'$TOOL' is needed to test the site, please install it or use ./test_it-dckr.sh"
		exit 1
	fi
done

if [[ -e requirements.txt ]]; then
	if [[ ! -d venv ]]; then
		python3 -m venv venv
	fi
	. ./venv/bin/activate
	pip install -r requirements.txt
fi

if [[ -e Gemfile ]]; then
	echo "*** Installing Gems in Gemfile ***"
	bundle install
	EXEC="bundle exec"
fi

npm ci

./update.sh
rm -rf _site/* jekyll-build.log
$EXEC jekyll build --future 2>&1 | grep -Ev 'rb:[0-9]+: warning' 2>&1 | tee jekyll-build.log
$EXEC ./proof_html.sh
