From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.buildPythonPackage: enable verbose output with `pyproject`
Date: Mon, 17 May 2021 12:05:52 +0000
Message-ID: <123351.c842270322@nixpkgs.nixlore.dev>
In-Reply-To: <123351@nixpkgs.nixlore.dev>
References: <123351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123351#issuecomment-842270322
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123351` at c6a46876 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  853 packages marked as broken and skipped:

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

  18069 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EBTKS
- Fabric (python38Packages.Fabric)
- MACS2
- MIDIVisualizer
- OSCAR
- R
- SDL_Pango
- SDL_mixer
- ...

  87 packages built successfully:

- asciidoctor
- gdk-pixbuf
- gi-docgen
- pango (gnome2.pango)
- jpylyzer (python38Packages.jpylyzer)
- lasem
- libinput
- libnotify
- openjpeg
- python38Packages.Babel
- python38Packages.Mako
- python38Packages.apipkg
- python38Packages.arrow
- python38Packages.astor
- python38Packages.async_generator
- python38Packages.backcall
- python38Packages.backports-entry-points-selectable
- python38Packages.beautifulsoup4
- python38Packages.betamax
- python38Packages.blinker
- python38Packages.brotli
- python38Packages.chardet
- python38Packages.click
- python38Packages.cloudpickle
- python38Packages.deprecation
- python38Packages.django (python38Packages.django_2)
- python38Packages.entrypoints
- python38Packages.et_xmlfile
- python38Packages.execnet
- python38Packages.flake8
- python38Packages.flaky
- python38Packages.flit-core
- python38Packages.freezegun
- python38Packages.gunicorn
- python38Packages.html5lib
- python38Packages.hyperlink
- python38Packages.hypothesis
- python38Packages.idna
- python38Packages.intreehooks
- python38Packages.iso8601
- python38Packages.jdcal
- python38Packages.jinja2
- python38Packages.libevdev
- python38Packages.mccabe
- python38Packages.multidict
- python38Packages.munkres
- python38Packages.openpyxl
- python38Packages.packaging
- python38Packages.pathpy
- python38Packages.pep517
- python38Packages.pickleshare
- python38Packages.pipBuildHook
- python38Packages.py-cpuinfo
- python38Packages.pyasn1-modules
- python38Packages.pycairo
- python38Packages.pydocstyle
- python38Packages.pygobject3
- python38Packages.pylama
- python38Packages.pytest (python38Packages.pytest_6)
- python38Packages.pytest-asyncio
- python38Packages.pytest-benchmark
- python38Packages.pytestcov (python38Packages.pytest-cov)
- python38Packages.pytest-expect
- python38Packages.pytest-flake8
- python38Packages.pytest-forked
- python38Packages.pytest-freezegun
- python38Packages.pytest-mock
- python38Packages.pytestrunner (python38Packages.pytest-runner)
- python38Packages.pytest-subtests
- python38Packages.pytest-timeout
- python38Packages.pytest-xdist (python38Packages.pytest_xdist)
- python38Packages.pytestCheckHook
- python38Packages.pytest_4
- python38Packages.pytoml
- python38Packages.requests
- python38Packages.requests_download
- python38Packages.responses
- python38Packages.send2trash
- python38Packages.simplejson
- python38Packages.smartypants
- python38Packages.sqlparse
- python38Packages.tappy
- python38Packages.text-unidecode
- python38Packages.typogrify
- python38Packages.urllib3
- python38Packages.webencodings
- python38Packages.yarl

--------

Result of `nixpkgs-review pr 123351` at c6a46876 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  964 packages marked as broken and skipped:

- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- agdaPackages.iowa-stdlib
- aldor
- ams-lv2
- amuleDaemon
- aqemu
- artyFX
- ...

  16871 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EBTKS
- Fabric (python38Packages.Fabric)
- MACS2
- MIDIVisualizer
- R
- SDL_Pango
- SDL_mixer
- a2jmidid
- ...

  88 packages built successfully:

- asciidoctor
- gdk-pixbuf
- gi-docgen
- pango (gnome2.pango)
- jpylyzer (python38Packages.jpylyzer)
- lasem
- libinput
- libnotify
- libxlsxwriter
- openjpeg
- python38Packages.Babel
- python38Packages.Mako
- python38Packages.apipkg
- python38Packages.arrow
- python38Packages.astor
- python38Packages.async_generator
- python38Packages.backcall
- python38Packages.backports-entry-points-selectable
- python38Packages.beautifulsoup4
- python38Packages.betamax
- python38Packages.bleach
- python38Packages.blinker
- python38Packages.brotli
- python38Packages.chardet
- python38Packages.click
- python38Packages.cloudpickle
- python38Packages.deprecation
- python38Packages.django (python38Packages.django_2)
- python38Packages.entrypoints
- python38Packages.et_xmlfile
- python38Packages.execnet
- python38Packages.flake8
- python38Packages.flaky
- python38Packages.flit-core
- python38Packages.freezegun
- python38Packages.gunicorn
- python38Packages.html5lib
- python38Packages.hyperlink
- python38Packages.hypothesis
- python38Packages.idna
- python38Packages.intreehooks
- python38Packages.iso8601
- python38Packages.jdcal
- python38Packages.jinja2
- python38Packages.libevdev
- python38Packages.mccabe
- python38Packages.multidict
- python38Packages.munkres
- python38Packages.openpyxl
- python38Packages.packaging
- python38Packages.pathpy
- python38Packages.pep517
- python38Packages.pickleshare
- python38Packages.py-cpuinfo
- python38Packages.pyasn1-modules
- python38Packages.pycairo
- python38Packages.pydocstyle
- python38Packages.pygobject3
- python38Packages.pylama
- python38Packages.pytest (python38Packages.pytest_6)
- python38Packages.pytest-asyncio
- python38Packages.pytest-benchmark
- python38Packages.pytestcov (python38Packages.pytest-cov)
- python38Packages.pytest-expect
- python38Packages.pytest-flake8
- python38Packages.pytest-forked
- python38Packages.pytest-freezegun
- python38Packages.pytest-mock
- python38Packages.pytestrunner (python38Packages.pytest-runner)
- python38Packages.pytest-subtests
- python38Packages.pytest-timeout
- python38Packages.pytest-xdist (python38Packages.pytest_xdist)
- python38Packages.pytest_4
- python38Packages.pytoml
- python38Packages.requests
- python38Packages.responses
- python38Packages.send2trash
- python38Packages.simplejson
- python38Packages.smartypants
- python38Packages.sqlparse
- python38Packages.tappy
- python38Packages.text-unidecode
- python38Packages.traitlets
- python38Packages.typogrify
- python38Packages.urllib3
- python38Packages.webencodings
- python38Packages.yarl
- volk
