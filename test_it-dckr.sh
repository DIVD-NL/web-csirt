#!/bin/bash

docker run \
	--volume="$PWD:/root/project:delegated" \
	--entrypoint /bin/sh \
	-ti alpine \
	-c "
		apk update && apk upgrade && apk add bash python3 py3-requests ruby ruby-dev ruby-bundler build-base git jq nodejs npm
		cd /root/project/;
		npm ci
		if [[ -e Gemfile ]]; then
			echo \"*** Installing Gems in Gemfile ***\"
			bundle install
			EXEC=\"bundle exec\"
		fi
		git config --global --add safe.directory /root/project/www.divd.nl
		./update.sh
		rm -rf _site/* jekyll-build.log
		\$EXEC jekyll build --future 2>&1 | grep -Ev 'rb:[0-9]+: warning' 2>&1 | tee jekyll-build.log
		\$EXEC ./proof_html.sh
	"
