From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: remove unnecessary patch
Date: Mon, 26 Apr 2021 18:13:51 +0000
Message-ID: <120760.c827045699@nixpkgs.nixlore.dev>
In-Reply-To: <120760@nixpkgs.nixlore.dev>
References: <120760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120760#issuecomment-827045699
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120760` at 03242983 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1324 packages marked as broken and skipped:

- adobe-reader
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- adoptopenjdk-jre-openj9-bin-13
- adoptopenjdk-jre-openj9-bin-14
- adoptopenjdk-openj9-bin-13
- adoptopenjdk-openj9-bin-14
- agdaPackages.iowa-stdlib
- ...

  1 package failed to build:

- ophis <https://gist.github.com/a77086ca5d883917e03ca3c8c380ff9f>

  28288 packages skipped due to time constraints:

- AusweisApp2
- CHOWTapeModel
- DisnixWebService
- EBTKS
- EmptyEpsilon
- Fabric (python38Packages.Fabric)
- LAStools
- LASzip
- LASzip2
- Literate
- ...

  331 packages built successfully:

- asciidoc
- cacert
- docutils (python38Packages.docutils)
- fribidi
- giflib
- gnu-efi
- python3 (gnuradioPackages.python ,python38 ,python38Packages.python ,sourcehut.python)
- isocodes
- itstool
- jpylyzer (python38Packages.jpylyzer)
- kmod
- libGL
- libapparmor
- libedit
- libevdev
- libglvnd
- libmicrodns
- libsysprof-capture
- libvdpau
- meson
- ncurses (ncurses6)
- ninja
- pciutils
- postiats-utilities
- python38Packages.Babel
- python38Packages.Mako
- python38Packages.alabaster
- python38Packages.apipkg
- python38Packages.appdirs
- python38Packages.async-timeout
- python38Packages.async_generator
- python38Packages.atomicwrites
- python38Packages.attrs
- python38Packages.automat
- python38Packages.backcall
- python38Packages.backports-entry-points-selectable
- python38Packages.blinker
- python38Packages.bootstrapped-pip
- python38Packages.brotli
- python38Packages.certifi
- python38Packages.click
- python38Packages.cloudpickle
- python38Packages.colorama
- python38Packages.constantly
- python38Packages.cookies
- python38Packages.coverage
- python38Packages.cppy
- python38Packages.cycler
- python38Packages.dateutil (python38Packages.python-dateutil)
- python38Packages.decorator
- python38Packages.deprecation
- python38Packages.distlib
- python38Packages.django (python38Packages.django_2)
- python38Packages.ecdsa
- python38Packages.eradicate
- python38Packages.execnet
- python38Packages.extras
- python38Packages.filelock
- python38Packages.flake8
- python38Packages.flaky
- python38Packages.flit-core
- python38Packages.freezegun
- python38Packages.gitdb
- python38Packages.gunicorn
- python38Packages.gyp
- python38Packages.hijri-converter
- python38Packages.hyperlink
- python38Packages.idna
- python38Packages.imagesize
- python38Packages.importlib-metadata
- python38Packages.incremental
- python38Packages.iniconfig
- python38Packages.intreehooks
- python38Packages.ipython_genutils
- python38Packages.iso8601
- python38Packages.itsdangerous
- python38Packages.jinja2
- python38Packages.jupyterlab-pygments
- python38Packages.lazy-object-proxy
- python38Packages.libevdev
- python38Packages.libselinux
- python38Packages.libxml2
- python38Packages.libxslt
- python38Packages.linecache2
- python38Packages.m2r
- python38Packages.markupsafe
- python38Packages.mccabe
- python38Packages.mistune (python38Packages.mistune_0_8)
- python38Packages.mock
- python38Packages.mongoengine
- python38Packages.more-itertools
- python38Packages.mpmath
- python38Packages.multidict
- python38Packages.nest-asyncio
- python38Packages.nose
- python38Packages.nose-exclude
- python38Packages.nose_warnings_filters
- python38Packages.nosexcover
- python38Packages.olefile
- python38Packages.outcome
- python38Packages.packaging
- python38Packages.pandocfilters
- python38Packages.parameterized
- python38Packages.pbr
- python38Packages.pep517
- python38Packages.pexpect
- python38Packages.pip
- python38Packages.pipBuildHook
- python38Packages.pipInstallHook
- python38Packages.pkgconfig
- python38Packages.pluggy
- python38Packages.ply
- python38Packages.pretend
- python38Packages.prometheus_client
- python38Packages.psutil
- python38Packages.ptyprocess
- python38Packages.py
- python38Packages.pyasn1
- python38Packages.pyasn1-modules
- python38Packages.pycodestyle
- python38Packages.pycparser
- python38Packages.pyflakes
- python38Packages.pygments
- python38Packages.pyhamcrest
- python38Packages.pymeeus
- python38Packages.pymongo
- python38Packages.pyparsing
- python38Packages.pyperf
- python38Packages.pysocks
- python38Packages.pytest (python38Packages.pytest_6)
- python38Packages.pytest-asyncio
- python38Packages.pytestcov (python38Packages.pytest-cov)
- python38Packages.pytest-expect
- python38Packages.pytest-flake8
- python38Packages.pytest-forked
- python38Packages.pytest-freezegun
- python38Packages.pytest-mock
- python38Packages.pytestrunner (python38Packages.pytest-runner)
- python38Packages.pytest-subtests
- python38Packages.pytest-xdist (python38Packages.pytest_xdist)
- python38Packages.pytestCheckHook
- python38Packages.pythonCatchConflictsHook
- python38Packages.pythonImportsCheckHook
- python38Packages.python_mimeparse
- python38Packages.pytoml
- python38Packages.pytz
- python38Packages.recursivePthLoader
- python38Packages.redis
- python38Packages.rednose
- python38Packages.ruamel-base (python38Packages.ruamel_base)
- python38Packages.ruamel-yaml (python38Packages.ruamel_yaml)
- python38Packages.ruamel-yaml-clib (python38Packages.ruamel_yaml_clib)
- python38Packages.semantic-version
- python38Packages.send2trash
- python38Packages.setuptools
- python38Packages.setuptools-rust
- python38Packages.setuptools-scm (python38Packages.setuptools_scm)
- python38Packages.setuptoolsBuildHook
- python38Packages.setuptoolsCheckHook
- python38Packages.simplejson
- python38Packages.six
- python38Packages.smartypants
- python38Packages.smmap
- python38Packages.sortedcontainers
- python38Packages.soupsieve
- python38Packages.sphinxcontrib-applehelp
- python38Packages.sphinxcontrib-devhelp
- python38Packages.sphinxcontrib-htmlhelp
- python38Packages.sphinxcontrib-jsmath
- python38Packages.sphinxcontrib-qthelp
- python38Packages.sphinxcontrib-serializinghtml
- python38Packages.sphinxcontrib-websupport
- python38Packages.sqlparse
- python38Packages.terminado
- python38Packages.termstyle
- python38Packages.testpath
- python38Packages.text-unidecode
- python38Packages.toml
- python38Packages.tomlkit
- python38Packages.tornado
- python38Packages.traceback2
- python38Packages.typing-extensions
- python38Packages.typogrify
- python38Packages.tzlocal
- python38Packages.u-msgpack-python
- python38Packages.ukpostcodeparser
- python38Packages.unittest2
- python38Packages.urllib3
- python38Packages.vcversioner
- python38Packages.wcwidth
- python38Packages.webencodings
- python38Packages.wheel
- python38Packages.wheelUnpackHook
- python38Packages.whoosh
- python38Packages.wrapPython
- python38Packages.wrapt
- python38Packages.yarl
- python38Packages.zipp
- python38Packages.zope_event
- python38Packages.zope_interface
- python39 (python39Packages.python)
- python39Packages.alabaster
- python39Packages.appdirs
- python39Packages.async-timeout
- python39Packages.atomicwrites
- python39Packages.attrs
- python39Packages.automat
- python39Packages.bootstrapped-pip
- python39Packages.certifi
- python39Packages.colorama
- python39Packages.constantly
- python39Packages.coverage
- python39Packages.dateutil (python39Packages.python-dateutil)
- python39Packages.defusedxml
- python39Packages.distlib
- python39Packages.docutils
- python39Packages.eradicate
- python39Packages.filelock
- python39Packages.imagesize
- python39Packages.importlib-metadata
- python39Packages.incremental
- python39Packages.iniconfig
- python39Packages.ipython_genutils
- python39Packages.itsdangerous
- python39Packages.linecache2
- python39Packages.m2r
- python39Packages.markupsafe
- python39Packages.mistune (python39Packages.mistune_0_8)
- python39Packages.mock
- python39Packages.more-itertools
- python39Packages.nose
- python39Packages.nosexcover
- python39Packages.olefile
- python39Packages.outcome
- python39Packages.packaging
- python39Packages.pandocfilters
- python39Packages.parameterized
- python39Packages.pbr
- python39Packages.pexpect
- python39Packages.pip
- python39Packages.pipBuildHook
- python39Packages.pipInstallHook
- python39Packages.pkgconfig
- python39Packages.pluggy
- python39Packages.pretend
- python39Packages.ptyprocess
- python39Packages.py
- python39Packages.pyasn1
- python39Packages.pycodestyle
- python39Packages.pycparser
- python39Packages.pyflakes
- python39Packages.pygments
- python39Packages.pyhamcrest
- python39Packages.pyparsing
- python39Packages.pyperf
- python39Packages.pysocks
- python39Packages.pythonCatchConflictsHook
- python39Packages.pythonImportsCheckHook
- python39Packages.pytz
- python39Packages.recursivePthLoader
- python39Packages.redis
- python39Packages.ruamel-base (python39Packages.ruamel_base)
- python39Packages.semantic-version
- python39Packages.setuptools
- python39Packages.setuptools-rust
- python39Packages.setuptools-scm (python39Packages.setuptools_scm)
- python39Packages.setuptoolsBuildHook
- python39Packages.setuptoolsCheckHook
- python39Packages.six
- python39Packages.sortedcontainers
- python39Packages.soupsieve
- python39Packages.sphinxcontrib-applehelp
- python39Packages.sphinxcontrib-devhelp
- python39Packages.sphinxcontrib-htmlhelp
- python39Packages.sphinxcontrib-jsmath
- python39Packages.sphinxcontrib-qthelp
- python39Packages.sphinxcontrib-serializinghtml
- python39Packages.sphinxcontrib-websupport
- python39Packages.terminado
- python39Packages.termstyle
- python39Packages.testpath
- python39Packages.toml
- python39Packages.tornado
- python39Packages.traceback2
- python39Packages.typing-extensions
- python39Packages.tzlocal
- python39Packages.u-msgpack-python
- python39Packages.ukpostcodeparser
- python39Packages.unittest2
- python39Packages.vcversioner
- python39Packages.wcwidth
- python39Packages.wheel
- python39Packages.wheelUnpackHook
- python39Packages.wrapPython
- python39Packages.zipp
- python39Packages.zope_event
- python39Packages.zope_interface
- readline (readline6 ,readline63)
- readline70
- readline80
- tmux
- w3m-batch
- waf
- wafHook
- xhtml1
- xkeyboard_config (xorg.xkeyboardconfig)
- xmlto
- xorg.libICE
- xorg.libX11
- xorg.libXScrnSaver
- xorg.libXau
- xorg.libXcomposite
- xorg.libXcursor
- xorg.libXdmcp
- xorg.libXext
- xorg.libXfixes
- xorg.libXi
- xorg.libXinerama
- xorg.libXrandr
- xorg.libXrender
- xorg.libXtst
- xorg.libXv
- xorg.libXxf86vm
- xorg.libxcb
- xorg.xcbproto
- xorg.xcbutil
- xorg.xcbutilimage
- xorg.xcbutilkeysyms
- xorg.xcbutilrenderutil
- xorg.xcbutilwm
- xorg.xorgproto

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/ncurses/default.nix:149:3:
```
    |
149 |   meta = {
    |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
