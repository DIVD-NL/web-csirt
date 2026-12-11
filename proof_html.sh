#!/bin/bash
set -e # Need to fail on error
#
# Prerequisites
# bundle install   (html-proofer)
# npm ci           (html-validate)
# jq

echo "*** Internal link check ***"
export LANG=en_US.UTF-8
bundle exec htmlproofer \
	--disable_external \
	--allow-hash-href  \
	--ignore-urls="/#english/,/www.bacnet.org/,/fish2.com/,/www.sicommnet.net/" \
	_site
echo "*** HTML validation ***"
npx --no-install html-validate "_site/**/*.html"
echo "------------------------------------------------------------------------------------"
echo " HTML checked and found flawles, \0/ \0/ \0/ \0/ \0/ \0/ "
echo "------------------------------------------------------------------------------------"
if [[ -e jekyll-build.log ]]; then
	ERRORS=$( grep -i ERROR jekyll-build.log | grep -v DIVD-3000-0000 | wc -l )
	WARNS=$( grep WARN jekyll-build.log | wc -l )
	if [[ $WARNS -gt 0 ]] ; then
		echo "There are $WARNS warnings in the Jekyll build log"
		grep -i 'WARN' jekyll-build.log
	fi
	if [[ $ERRORS -gt 0 ]] ; then
		echo "------------------------------------------------------------------------------------"
		echo "There are $ERRORS errors in the Jekyll build log, not good enough!"
		grep -i 'ERROR' jekyll-build.log
		exit 1
	fi
fi
for j in _site/csv/*.json; do
	echo -n "Checking if json file '$j' is valid..."
	cat $j | jq > /dev/null
	echo "done"
done
