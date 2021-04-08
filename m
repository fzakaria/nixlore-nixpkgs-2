From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-20.09] python3Packages.django_2: 2.2.19 -> 2.2.20
Date: Thu, 08 Apr 2021 09:37:39 +0000
Message-ID: <118793.c815613787@nixpkgs.nixlore.dev>
In-Reply-To: <118793@nixpkgs.nixlore.dev>
References: <118793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118793#issuecomment-815613787
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 118793` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

5 packages marked as broken and skipped:

- prospector
- python37Packages.django-sampledatahelper
- python37Packages.django_pipeline
- python38Packages.django-sampledatahelper
- python38Packages.django_pipeline

  1 package failed to build and are new build failure:

- python38Packages.debugpy: log was empty

172 packages built:

- buildbot (python38Packages.buildbot)
- buildbot-full (python38Packages.buildbot-full)
- buildbot-ui (python38Packages.buildbot-ui)
- cura
- gns3-gui
- gns3-server
- mailman-web (python38Packages.mailman-web)
- mkdocs
- octoprint
- python37Packages.alerta-server
- python37Packages.buildbot
- python37Packages.buildbot-full
- python37Packages.buildbot-ui
- python37Packages.channels
- python37Packages.channels-redis
- python37Packages.coreapi
- python37Packages.debugpy
- python37Packages.django (python37Packages.django_2_2 ,python37Packages.django_lts)
- python37Packages.django-allauth
- python37Packages.django-anymail
- python37Packages.django-auth-ldap
- python37Packages.django-cleanup
- python37Packages.django-configurations
- python37Packages.django-cors-headers
- python37Packages.django-csp
- python37Packages.django-discover-runner
- python37Packages.django-dynamic-preferences
- python37Packages.django-filter
- python37Packages.django-haystack
- python37Packages.django-ipware
- python37Packages.django-jinja
- python37Packages.django-logentry-admin
- python37Packages.django-mailman3
- python37Packages.django-maintenance-mode
- python37Packages.django-multiselectfield
- python37Packages.django-oauth-toolkit
- python37Packages.django-pglocks
- python37Packages.django-picklefield
- python37Packages.django-postgresql-netfields
- python37Packages.django-q
- python37Packages.django-ranged-response
- python37Packages.django-raster
- python37Packages.django-rest-auth
- python37Packages.django-sesame
- python37Packages.django-simple-captcha
- python37Packages.django-sites
- python37Packages.django-sr
- python37Packages.django-storages
- python37Packages.django-widget-tweaks
- python37Packages.django_appconf
- python37Packages.django_classytags
- python37Packages.django_colorful
- python37Packages.django_compat
- python37Packages.django_compressor
- python37Packages.django_contrib_comments
- python37Packages.django_environ
- python37Packages.django_extensions
- python37Packages.django_guardian
- python37Packages.django_hijack
- python37Packages.django_hijack_admin
- python37Packages.django_nose
- python37Packages.django_polymorphic
- python37Packages.django_redis
- python37Packages.django_reversion
- python37Packages.django_silk
- python37Packages.django_tagging
- python37Packages.django_taggit
- python37Packages.django_treebeard
- python37Packages.djangoql
- python37Packages.djangorestframework
- python37Packages.djangorestframework-jwt
- python37Packages.djangorestframework-simplejwt
- python37Packages.djmail
- python37Packages.drf-yasg
- python37Packages.easy-thumbnails
- python37Packages.filebrowser_safe
- python37Packages.google_cloud_error_reporting
- python37Packages.google_cloud_logging
- python37Packages.graphite-web
- python37Packages.hyperkitty
- python37Packages.libthumbor
- python37Packages.livereload
- python37Packages.mailman-web
- python37Packages.nplusone
- python37Packages.pelican
- python37Packages.postorius
- python37Packages.pyjade
- python37Packages.pylint-django
- python37Packages.pytest-django
- python37Packages.sentry-sdk
- python37Packages.suseapi
- python37Packages.typogrify
- python37Packages.waitress-django
- python38Packages.alerta-server
- python38Packages.channels
- python38Packages.channels-redis
- python38Packages.coreapi
- python38Packages.django (python38Packages.django_2_2 ,python38Packages.django_lts)
- python38Packages.django-allauth
- python38Packages.django-anymail
- python38Packages.django-auth-ldap
- python38Packages.django-cleanup
- python38Packages.django-configurations
- python38Packages.django-cors-headers
- python38Packages.django-csp
- python38Packages.django-discover-runner
- python38Packages.django-dynamic-preferences
- python38Packages.django-filter
- python38Packages.django-haystack
- python38Packages.django-ipware
- python38Packages.django-jinja
- python38Packages.django-logentry-admin
- python38Packages.django-mailman3
- python38Packages.django-maintenance-mode
- python38Packages.django-multiselectfield
- python38Packages.django-oauth-toolkit
- python38Packages.django-pglocks
- python38Packages.django-picklefield
- python38Packages.django-postgresql-netfields
- python38Packages.django-q
- python38Packages.django-ranged-response
- python38Packages.django-raster
- python38Packages.django-rest-auth
- python38Packages.django-sesame
- python38Packages.django-simple-captcha
- python38Packages.django-sites
- python38Packages.django-sr
- python38Packages.django-storages
- python38Packages.django-widget-tweaks
- python38Packages.django_appconf
- python38Packages.django_classytags
- python38Packages.django_colorful
- python38Packages.django_compat
- python38Packages.django_compressor
- python38Packages.django_contrib_comments
- python38Packages.django_environ
- python38Packages.django_extensions
- python38Packages.django_guardian
- python38Packages.django_hijack
- python38Packages.django_hijack_admin
- python38Packages.django_nose
- python38Packages.django_polymorphic
- python38Packages.django_redis
- python38Packages.django_reversion
- python38Packages.django_silk
- python38Packages.django_tagging
- python38Packages.django_taggit
- python38Packages.django_treebeard
- python38Packages.djangoql
- python38Packages.djangorestframework
- python38Packages.djangorestframework-jwt
- python38Packages.djangorestframework-simplejwt
- python38Packages.djmail
- python38Packages.drf-yasg
- python38Packages.easy-thumbnails
- python38Packages.filebrowser_safe
- python38Packages.google_cloud_error_reporting
- python38Packages.google_cloud_logging
- python38Packages.graphite-web
- python38Packages.hyperkitty
- python38Packages.libthumbor
- python38Packages.livereload
- python38Packages.nplusone
- python38Packages.pelican
- python38Packages.postorius
- python38Packages.pyjade
- python38Packages.pylint-django
- python38Packages.pytest-django
- python38Packages.sentry-sdk
- python38Packages.suseapi
- python38Packages.typogrify
- python38Packages.waitress-django
