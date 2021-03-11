From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python3Packages.more-itertools: 8.6.0 -> 8.7.0
Date: Thu, 11 Mar 2021 01:47:35 +0000
Message-ID: <115850.c796363063@nixpkgs.nixlore.dev>
In-Reply-To: <115850@nixpkgs.nixlore.dev>
References: <115850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115850#issuecomment-796363063
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a (partial build) of the dependent packages. Not complete, but I saw no problems.

------

Result of `nixpkgs-review pr 115850` at ff63409d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  657 packages marked as broken and skipped:

- adobe-reader
- agdaPackages.iowa-stdlib
- aldor
- aliceml
- amule
- amuleDaemon
- amuleGui
- aqemu
- atom-beta
- autotrace
- ...

  18112 packages skipped due to time constraints:

- AusweisApp2
- EBTKS
- EmptyEpsilon
- Fabric
- Literate
- MIDIVisualizer
- OSCAR
- R
- SDL
- SDL2
- ...

  83 packages built successfully:

- asciidoctor
- atk (gnome2.atk ,gnome3.atk)
- cairo (gnome2.cairo)
- epoxy
- gdk-pixbuf
- gobject-introspection (gnome3.gobject-introspection)
- gsettings-desktop-schemas (gnome3.gsettings-desktop-schemas)
- harfbuzz
- json-glib
- libGL
- libass
- libqrtr-glib
- libva
- mesa
- pango
- python38Packages.Babel
- python38Packages.Mako
- python38Packages.apipkg
- python38Packages.astor
- python38Packages.async_generator
- python38Packages.backcall
- python38Packages.blinker
- python38Packages.brotli
- python38Packages.cachy
- python38Packages.cleo
- python38Packages.click
- python38Packages.clikit
- python38Packages.cloudpickle
- python38Packages.entrypoints
- python38Packages.et_xmlfile
- python38Packages.execnet
- python38Packages.flake8
- python38Packages.flaky
- python38Packages.freezegun
- python38Packages.gunicorn
- python38Packages.html5lib
- python38Packages.intreehooks
- python38Packages.iso8601
- python38Packages.jdcal
- python38Packages.jinja2
- python38Packages.libevdev
- python38Packages.mccabe
- python38Packages.more-itertools
- python38Packages.msgpack
- python38Packages.multidict
- python38Packages.munkres
- python38Packages.openpyxl
- python38Packages.pastel
- python38Packages.pathpy
- python38Packages.pep517
- python38Packages.pickleshare
- python38Packages.pluggy
- python38Packages.psutil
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
- python38Packages.send2trash
- python38Packages.simplejson
- python38Packages.sqlparse
- python38Packages.text-unidecode
- python38Packages.webencodings
- python38Packages.whoosh
- python38Packages.xlrd
- python38Packages.yarl
