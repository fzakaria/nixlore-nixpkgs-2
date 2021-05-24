From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] rebar3: 3.16.0 -> 3.16.1
Date: Mon, 24 May 2021 21:39:16 +0000
Message-ID: <124300.c847353625@nixpkgs.nixlore.dev>
In-Reply-To: <124300@nixpkgs.nixlore.dev>
References: <124300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124300#issuecomment-847353625
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124300` at c7499c9c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1683 packages marked as broken and skipped:

- Literate
- OVMF-CSM
- SDL_sixel
- acl2
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- agdaPackages.iowa-stdlib
- airtame
- ...

  4 packages failed to build:

- python38Packages.xhtml2pdf <https://gist.github.com/bfb6f169987fa5e0657ade1087c31d13>
- python38Packages.xmljson <https://gist.github.com/0ce0527db212990fa9c736b997131d0e>
- python38Packages.zc_buildout <https://gist.github.com/71574c3e4b0d03b10ff658648116cdd1> (python38Packages.zc_buildout221)
- python38Packages.zeep <https://gist.github.com/23d64b4dde3d0f2fe8389e881a39ee0d>

  30104 packages skipped due to time constraints:

- AMB-plugins
- AusweisApp2
- CHOWTapeModel
- CoinMP
- DisnixWebService
- EBTKS
- EmptyEpsilon
- FIL-plugins
- LAStools
- LASzip
- ...

  432 packages built successfully:

- Fabric (python38Packages.Fabric)
- php (apacheHttpdPackages.php ,php74)
- asciidoc-full
- auditwheel
- awslogs
- bashate
- bison
- caerbannog
- cligh
- clipper
- cmake-format
- coloredlogs (python38Packages.coloredlogs)
- colorz
- docbook2x
- docbook_xml_dtd_45
- docker-compose
- elasticsearch-curator
- esptool
- fftwFloat (fftwSinglePrec)
- flootty
- fontconfig
- gdown (python38Packages.gdown)
- gettext
- gfortran (gfortran9)
- git-big-picture
- git-machete
- grabserial
- hfinger
- isocodes
- itstool
- jiten
- jq
- libGLU (mesa_glu)
- libcap
- libopus
- libseccomp
- libtheora
- libtiff
- lieer
- lsof
- lzip
- m2r
- matrix-dl
- mopidy-mpd
- nextcloud-news-updater
- nix-prefetch-github (python38Packages.nix-prefetch-github)
- ntlmrecon
- pandoc-imagine
- pass-git-helper
- passExtensions.pass-import
- pdf-parser
- pdf-quench
- perfect-hash
- perl532Packages.FileListing
- perl532Packages.HTTPNegotiate
- perl532Packages.IOHTML
- pew
- pwgen-secure
- pykms
- pyprof2calltree (python38Packages.pyprof2calltree)
- python38Packages.IMAPClient
- python38Packages.JayDeBeApi
- python38Packages.Markups
- python38Packages.PasteDeploy
- python38Packages.aadict
- python38Packages.acebinf
- python38Packages.adafruit-platformdetect
- python38Packages.adext
- python38Packages.aioconsole
- python38Packages.aioinflux
- python38Packages.aiolyric
- python38Packages.alarmdecoder
- python38Packages.allpairspy
- python38Packages.ansiwrap
- python38Packages.anyjson
- python38Packages.appdirs
- python38Packages.aresponses
- python38Packages.arpeggio
- python38Packages.aspy-yaml
- python38Packages.async_generator
- python38Packages.atenpdu
- python38Packages.awslambdaric
- python38Packages.azure-cosmosdb-table
- python38Packages.azure-datalake-store
- python38Packages.azure-functions-devops-build
- python38Packages.azure-graphrbac
- python38Packages.azure-mgmt-advisor
- python38Packages.azure-mgmt-consumption
- python38Packages.azure-mgmt-datalake-store
- python38Packages.azure-mgmt-imagebuilder
- python38Packages.azure-mgmt-iothubprovisioningservices
- python38Packages.azure-mgmt-managedservices
- python38Packages.azure-mgmt-netapp
- python38Packages.azure-mgmt-redhatopenshift
- python38Packages.azure-mgmt-relay
- python38Packages.azure-mgmt-servicefabric
- python38Packages.azure-mgmt-sqlvirtualmachine
- python38Packages.babelgladeextractor
- python38Packages.backports-datetime-fromisoformat
- python38Packages.backports-zoneinfo
- python38Packages.backports_unittest-mock
- python38Packages.basiciw
- python38Packages.bc-python-hcl2
- python38Packages.bcdoc
- python38Packages.beanstalkc
- python38Packages.bespon
- python38Packages.betamax-serializers
- python38Packages.biplist
- python38Packages.bitstruct
- python38Packages.bluepy-devices
- python38Packages.brottsplatskartan
- python38Packages.bugsnag
- python38Packages.buildbot-plugins.console-view
- python38Packages.buildbot-plugins.grid-view
- python38Packages.canonicaljson
- python38Packages.capturer
- python38Packages.carbon
- python38Packages.channels-redis
- python38Packages.characteristic
- python38Packages.cli-helpers
- python38Packages.click-threading
- python38Packages.clldutils
- python38Packages.clvm-tools
- python38Packages.cmigemo
- python38Packages.coapthon3
- python38Packages.colorclass
- python38Packages.concurrent-log-handler
- python38Packages.consonance
- python38Packages.contexter
- python38Packages.crytic-compile
- python38Packages.cssmin
- python38Packages.cwcwidth
- python38Packages.cxxfilt
- python38Packages.daemonocle
- python38Packages.datamodeldict
- python38Packages.ddt
- python38Packages.debian
- python38Packages.deepmerge
- python38Packages.dendropy
- python38Packages.django (python38Packages.django_2)
- python38Packages.django-auth-ldap
- python38Packages.django-oauth-toolkit
- python38Packages.djangorestframework-simplejwt
- python38Packages.doc8
- python38Packages.dockerfile-parse
- python38Packages.docopt
- python38Packages.docrep
- python38Packages.dotty-dict
- python38Packages.drf-yasg
- python38Packages.easydict
- python38Packages.elasticsearch
- python38Packages.emv
- python38Packages.entrypoints
- python38Packages.etebase
- python38Packages.evdev
- python38Packages.ewmh
- python38Packages.exifread
- python38Packages.expects
- python38Packages.extractcode
- python38Packages.faadelays
- python38Packages.facedancer
- python38Packages.fastecdsa
- python38Packages.fido2
- python38Packages.fixtures
- python38Packages.flask-babel
- python38Packages.flask-limiter
- python38Packages.flask_principal
- python38Packages.flask_testing
- python38Packages.flaskbabel
- python38Packages.flexmock
- python38Packages.flickrapi
- python38Packages.flufl_bounce
- python38Packages.fontparts
- python38Packages.fpdf
- python38Packages.funcparserlib
- python38Packages.future-fstrings
- python38Packages.gcsfs
- python38Packages.genome-collector
- python38Packages.geomet
- python38Packages.gflags
- python38Packages.gidgethub
- python38Packages.github3_py
- python38Packages.google-api-core
- python38Packages.google-auth
- python38Packages.google-cloud-core
- python38Packages.google-i18n-address
- python38Packages.gpapi
- python38Packages.gplaycli
- python38Packages.graphite_beacon
- python38Packages.graphviz
- python38Packages.grappelli_safe
- python38Packages.gtts-token
- python38Packages.gviz-api
- python38Packages.ha-ffmpeg
- python38Packages.halo
- python38Packages.helpdev
- python38Packages.homepluscontrol
- python38Packages.httpserver
- python38Packages.httpsig
- python38Packages.humblewx
- python38Packages.hvac
- python38Packages.iapws
- python38Packages.iaqualink
- python38Packages.icmplib
- python38Packages.ipywidgets
- python38Packages.jaraco_logging
- python38Packages.jdatetime
- python38Packages.jeepney
- python38Packages.jinja2
- python38Packages.journalwatch
- python38Packages.jsonpatch
- python38Packages.jsonrpc-async
- python38Packages.jsonrpclib-pelix
- python38Packages.jupyter_console
- python38Packages.karton-classifier
- python38Packages.langcodes
- python38Packages.lazy
- python38Packages.lexid
- python38Packages.libevdev
- python38Packages.libkeepass
- python38Packages.libxslt
- python38Packages.limitlessled
- python38Packages.lyricwikia
- python38Packages.lzstring
- python38Packages.mailcap-fix
- python38Packages.mediafile
- python38Packages.mininet-python
- python38Packages.mongodict
- python38Packages.monkeyhex
- python38Packages.mox3
- python38Packages.mss
- python38Packages.multidict
- python38Packages.multiset
- python38Packages.nad-receiver
- python38Packages.nclib
- python38Packages.nine
- python38Packages.nocaselist
- python38Packages.notedown
- python38Packages.npyscreen
- python38Packages.oci
- python38Packages.olefile
- python38Packages.openant
- python38Packages.ordereddict
- python38Packages.orvibo
- python38Packages.ovoenergy
- python38Packages.pa-ringbuffer
- python38Packages.pafy
- python38Packages.panflute
- python38Packages.parsy
- python38Packages.parver
- python38Packages.pastel
- python38Packages.pathspec
- python38Packages.pcpp
- python38Packages.pdfrw
- python38Packages.pefile
- python38Packages.pid
- python38Packages.pilkit
- python38Packages.plaster-pastedeploy
- python38Packages.pluggy
- python38Packages.plugincode
- python38Packages.ply
- python38Packages.prawcore
- python38Packages.psutil
- python38Packages.pudb
- python38Packages.pyahocorasick
- python38Packages.pyasn1-modules
- python38Packages.pybtex
- python38Packages.pycodestyle
- python38Packages.pyeight
- python38Packages.pyemby
- python38Packages.pyfaidx
- python38Packages.pyfiglet
- python38Packages.pygments
- python38Packages.pygtail
- python38Packages.pykka
- python38Packages.pykodi
- python38Packages.pykoplenti
- python38Packages.pylama
- python38Packages.pylast
- python38Packages.pylatexenc
- python38Packages.pylibconfig2
- python38Packages.pylru
- python38Packages.pymaging_png
- python38Packages.pymemoize
- python38Packages.pymsteams
- python38Packages.pynzb
- python38Packages.pyotgw
- python38Packages.pyroute2
- python38Packages.pyscrypt
- python38Packages.pysensors
- python38Packages.pysocks
- python38Packages.pysvg-py3
- python38Packages.pytenable
- python38Packages.pytest-asyncio
- python38Packages.pytest-black
- python38Packages.pytest-check
- python38Packages.pytest-console-scripts
- python38Packages.pytest-dependency
- python38Packages.pytest-django
- python38Packages.pytest-error-for-skips
- python38Packages.pytest-filter-subpackage
- python38Packages.pytest-flakes
- python38Packages.pytest-flask
- python38Packages.pytest-rerunfailures
- python38Packages.pytest-server-fixtures
- python38Packages.pytest-sugar
- python38Packages.python-didl-lite
- python38Packages.python-hosts
- python38Packages.python-http-client
- python38Packages.python-ldap-test
- python38Packages.python-multipart
- python38Packages.python-mystrom
- python38Packages.python-nmap
- python38Packages.python-oauth2
- python38Packages.python-pushover
- python38Packages.python-tado
- python38Packages.python-velbus
- python38Packages.pytoml
- python38Packages.pytomlpp
- python38Packages.pyunifi
- pyupgrade (python38Packages.pyupgrade)
- python38Packages.pyusb
- python38Packages.pyvesync
- python38Packages.pywatchman
- python38Packages.qtawesome
- python38Packages.quamash
- python38Packages.readchar
- python38Packages.requests-kerberos
- python38Packages.requests_download
- python38Packages.rfc3987
- python38Packages.riprova
- python38Packages.robotframework-sshlibrary
- python38Packages.rpmfile
- python38Packages.rpmfluff
- safety-cli (python38Packages.safety)
- python38Packages.secure
- python38Packages.selenium
- python38Packages.setuptools
- python38Packages.setuptools-scm-git-archive
- python38Packages.should-dsl
- python38Packages.smart-open
- python38Packages.smartypants
- python38Packages.snapcast
- python38Packages.sniffio
- python38Packages.sockjs-tornado
- python38Packages.socksipy-branch
- speedtest-cli (python38Packages.speedtest-cli)
- python38Packages.sphinx-argparse
- python38Packages.sphinx-markdown-parser
- sphinx-serve (python38Packages.sphinx-serve)
- python38Packages.sphinx-testing
- python38Packages.sphinxcontrib-fulltoc
- python38Packages.sphinxcontrib-websupport
- python38Packages.sphinxcontrib_plantuml
- python38Packages.spinners
- python38Packages.sqlparse
- python38Packages.srp
- python38Packages.sslib
- python38Packages.strategies
- python38Packages.stripe
- python38Packages.sumtypes
- python38Packages.supervise_api
- python38Packages.surt
- python38Packages.sybil
- python38Packages.tableaudocumentapi
- python38Packages.tempita
- python38Packages.tensorboard-plugin-wit
- python38Packages.text-unidecode
- python38Packages.textfsm
- python38Packages.textwrap3
- python38Packages.tls-parser
- python38Packages.tmb
- python38Packages.todoist
- python38Packages.tomlkit
- python38Packages.transmissionrpc
- python38Packages.treq
- python38Packages.trio
- python38Packages.tubeup
- python38Packages.tuyaha
- python38Packages.twofish
- python38Packages.txamqp
- python38Packages.txrequests
- python38Packages.unidecode
- python38Packages.unifiled
- unify (python38Packages.unify)
- python38Packages.untangle
- python38Packages.urwid
- python38Packages.userpath
- python38Packages.validators
- python38Packages.vcver
- python38Packages.venstarcolortouch
- python38Packages.veryprettytable
- python38Packages.virtkey
- python38Packages.vultr
- python38Packages.w3lib
- python38Packages.waitress
- python38Packages.waitress-django
- python38Packages.warlock
- python38Packages.warrant
- python38Packages.wcmatch
- python38Packages.webapp2
- python38Packages.wget
- python38Packages.whitenoise
- python38Packages.willow
- python38Packages.wsnsimpy
- python38Packages.wsproto
- python38Packages.xdis
- python38Packages.xlib
- python38Packages.xstatic-pygments
- python38Packages.yangson
- python38Packages.yarg
- python38Packages.zerorpc
- python38Packages.zm-py
- python39 (python39Packages.python)
- pyznap
- rebar3
- rofi-mpd
- solaar
- speexdsp
- swiftclient
- texinfo (texinfo6)
- tockloader
- toot
- transifex-client
- tzupdate
- urlscan
- weechatScripts.weechat-matrix
- wirelesstools
- xorex
- xorg.libXfixes
- xorg.libXi
- xorg.libXinerama

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 124300` at c7499c9c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- lfe_1_2

  5 packages built successfully:

- elixir_ls
- erlang-ls
- lfe (lfe_1_3)
- rebar3
- relxExe

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/build-managers/rebar3/default.nix:42:5:
```
   |
42 |     installPhase = ''
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/tools/build-managers/rebar3/default.nix:38:5:
```
   |
38 |     buildPhase = ''
   |     ^
```
