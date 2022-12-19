From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.types-python-dateutil: 2.8.19.4 -> 2.8.19.5, python310Packages.types-redis: 4.3.21.3 -> 4.3.21.6, python310Packages.types-pytz: 2022.6.0.1 -> 2022.7.0.0
Date: Mon, 19 Dec 2022 12:34:32 +0000
Message-ID: <206820.c1357603834@nixpkgs.nixlore.dev>
In-Reply-To: <206820@nixpkgs.nixlore.dev>
References: <206820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206820#issuecomment-1357603834
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 206820` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages marked as broken and skipped:

- python310Packages.tvdb_api
- python39Packages.tvdb_api
- truvari
- tvnamer

  1 package failed to build and already failed to build on hydra master:

- prospector: log was empty

227 packages built:

- adl
- anime-downloader
- apache-airflow (python310Packages.apache-airflow)
- autosuspend
- azure-cli
- barman
- buku
- chia
- cmake-format
- cmake-language-server
- coconut (python310Packages.coconut)
- conan
- cryptop
- cura
- cve-bin-tool
- datadog-agent
- datadog-process-agent
- dvc-with-remotes
- flitter
- home-assistant-component-tests.plugwise
- home-assistant-component-tests.ridwell
- home-assistant-component-tests.sia
- home-assistant-component-tests.simplisafe
- isort (python310Packages.isort)
- json-schema-for-humans (python310Packages.json-schema-for-humans)
- keepmenu
- mnamer
- mycli
- mypy (python310Packages.mypy)
- napari (python310Packages.napari)
- nix-pin
- openai (python310Packages.openai)
- paperless-ngx
- parsedmarc (python310Packages.parsedmarc)
- pgadmin4
- pokete
- portmod
- pwndbg
- pylint (python310Packages.pylint)
- python310Packages.adlfs
- python310Packages.aiokef
- python310Packages.aioridwell
- python310Packages.algebraic-data-types
- python310Packages.angr
- python310Packages.angrcli
- python310Packages.angrop
- python310Packages.applicationinsights
- python310Packages.avro-python3
- python310Packages.awkward
- python310Packages.awkward-cpp
- python310Packages.azure-identity
- python310Packages.baselines
- python310Packages.betterproto
- python310Packages.cairo-lang
- python310Packages.cattrs
- python310Packages.cirq
- python310Packages.cirq-rigetti
- python310Packages.concurrent-log-handler
- python310Packages.dataclasses-json
- python310Packages.diff-cover
- python310Packages.diofant
- python310Packages.django-stubs
- python310Packages.dragonfly
- python310Packages.duckdb
- python310Packages.duckdb-engine
- python310Packages.fingerprints
- python310Packages.flake8-import-order
- python310Packages.globus-sdk
- python310Packages.gradient
- python310Packages.ibis-framework
- python310Packages.ics
- python310Packages.immutables
- python310Packages.jupytext
- python310Packages.magicgui
- python310Packages.mkdocs-jupyter
- python310Packages.msal-extensions
- python310Packages.mypy-boto3-builder
- python310Packages.napari-npe2
- python310Packages.numpy-stl
- python310Packages.pandas-stubs
- python310Packages.pipdeptree
- python310Packages.pixelmatch
- python310Packages.plugwise
- python310Packages.portalocker
- python310Packages.progressbar2
- python310Packages.psygnal
- python310Packages.pylama
- python310Packages.pylint-celery
- python310Packages.pylint-django
- python310Packages.pylint-flask
- python310Packages.pylint-plugin-utils
- python310Packages.pyls-flake8
- python310Packages.pyls-isort
- python310Packages.pyls-spyder
- python310Packages.pylsp-mypy
- python310Packages.pynput
- python310Packages.pyquil
- python310Packages.pysiaalarm
- python310Packages.pysychonaut
- python310Packages.pytest-isort
- python310Packages.pytest-mypy
- python310Packages.pytest-mypy-plugins
- python310Packages.pytest-pylint
- python310Packages.python-lsp-black
- python310Packages.python-lsp-server
- python310Packages.python-utils
- python310Packages.requests-cache
- python310Packages.scancode-toolkit
- python310Packages.scikit-build-core
- python310Packages.setuptools-lint
- python310Packages.simplisafe-python
- spyder (python310Packages.spyder)
- python310Packages.spyse-python
- python310Packages.sqlglot
- python310Packages.statmake
- python310Packages.tatsu
- python310Packages.typed-settings
- python310Packages.types-python-dateutil
- python310Packages.types-pytz
- python310Packages.types-redis
- python310Packages.types-typed-ast
- python310Packages.typical
- python310Packages.uproot
- python310Packages.zimports
- python39Packages.adlfs
- python39Packages.aiokef
- python39Packages.aioridwell
- python39Packages.algebraic-data-types
- python39Packages.angr
- python39Packages.angrcli
- python39Packages.angrop
- python39Packages.apache-airflow
- python39Packages.applicationinsights
- python39Packages.avro-python3
- python39Packages.awkward
- python39Packages.awkward-cpp
- python39Packages.azure-identity
- python39Packages.baselines
- python39Packages.betterproto
- python39Packages.cairo-lang
- python39Packages.cattrs
- python39Packages.cirq
- python39Packages.cirq-rigetti
- python39Packages.coconut
- python39Packages.concurrent-log-handler
- python39Packages.dataclasses-json
- python39Packages.diff-cover
- python39Packages.diofant
- python39Packages.django-stubs
- python39Packages.dragonfly
- python39Packages.duckdb
- python39Packages.duckdb-engine
- python39Packages.fingerprints
- python39Packages.flake8-import-order
- python39Packages.globus-sdk
- python39Packages.gradient
- python39Packages.ibis-framework
- python39Packages.immutables
- python39Packages.isort
- python39Packages.json-schema-for-humans
- python39Packages.jupytext
- python39Packages.magicgui
- python39Packages.mkdocs-jupyter
- python39Packages.msal-extensions
- python39Packages.mypy
- python39Packages.napari
- python39Packages.napari-npe2
- python39Packages.numpy-stl
- python39Packages.openai
- python39Packages.pandas-stubs
- python39Packages.parsedmarc
- python39Packages.pipdeptree
- python39Packages.pixelmatch
- python39Packages.plugwise
- python39Packages.portalocker
- python39Packages.progressbar2
- python39Packages.psygnal
- python39Packages.pylama
- python39Packages.pylint
- python39Packages.pylint-celery
- python39Packages.pylint-django
- python39Packages.pylint-flask
- python39Packages.pylint-plugin-utils
- python39Packages.pyls-flake8
- python39Packages.pyls-isort
- python39Packages.pyls-spyder
- python39Packages.pylsp-mypy
- python39Packages.pynput
- python39Packages.pyquil
- python39Packages.pysiaalarm
- python39Packages.pysychonaut
- python39Packages.pytest-isort
- python39Packages.pytest-mypy
- python39Packages.pytest-mypy-plugins
- python39Packages.pytest-pylint
- python39Packages.python-lsp-black
- python39Packages.python-lsp-server
- python39Packages.python-utils
- python39Packages.requests-cache
- python39Packages.scancode-toolkit
- python39Packages.scikit-build-core
- python39Packages.setuptools-lint
- python39Packages.simplisafe-python
- python39Packages.spyder
- python39Packages.sqlglot
- python39Packages.statmake
- python39Packages.typed-settings
- python39Packages.types-python-dateutil
- python39Packages.types-pytz
- python39Packages.types-redis
- python39Packages.types-typed-ast
- python39Packages.uproot
- python39Packages.zimports
- qtile
- refurb
- remarkable-mouse
- sqlfluff
- streamdeck-ui
- sublime-music
- tests.testers.nixosTest-example
- thonny
- todoman
- topydo
- ulauncher
- vimPlugins.vim-isort
- vscode-extensions.ms-python.python
- zfs-replicate

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

buku:

got build log for '/nix/store/ni5cfwxawwfwc0h9lwd1zkb7pnsd2xp1-buku-4.7' from 'daemon'
When evaluating attribute ‘buku’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '@pytest.mark.slowtest' doesn't match anything in file 'tests/test_bukuDb.py'
Near pkgs/applications/misc/buku/default.nix:76:
```
   |
76 |     description = "Private cmdline bookmark manager";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

conan:

got build log for '/nix/store/5mklyaqvh86pm8yndrwi641hdc73lsnr-conan-1.49.0' from 'daemon'
When evaluating attribute ‘conan’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'PyYAML>=3.11, <6.0' doesn't match anything in file 'conans/requirements.txt'
Near pkgs/development/tools/build-managers/conan/default.nix:88:
```
   |
88 |     description = "Decentralized and portable C/C++ package manager";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

dvc-with-remotes:

got build log for '/nix/store/l8739l4y66bf6mq0wqmga025hynzj72d-dvc-2.17.0' from 'daemon'
When evaluating attribute ‘dvc-with-remotes’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/applications/version-management/dvc/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
flitter:

got build log for '/nix/store/hbdch9iaf0j0qx6h0jsjp95rzgdgx4sg-ocaml4.14.0-flitter-unstable-2020-10-05' from 'daemon'
When evaluating attribute ‘flitter’:
warning: unused-argument
Unused argument: `stdenv`.
Near pkgs/tools/misc/flitter/default.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'Unix.gettimeofday' doesn't match anything in file 'src/big.ml'
Near pkgs/tools/misc/flitter/default.nix:55:
```
   |
55 |     description = "A Livesplit-inspired speedrunning split timer for Linux/macOS terminal";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'sexp_option' doesn't match anything in file 'src/big.ml'
Near pkgs/tools/misc/flitter/default.nix:55:
```
   |
55 |     description = "A Livesplit-inspired speedrunning split timer for Linux/macOS terminal";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'sexp_list' doesn't match anything in file 'src/big.ml'
Near pkgs/tools/misc/flitter/default.nix:55:
```
   |
55 |     description = "A Livesplit-inspired speedrunning split timer for Linux/macOS terminal";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'sexp_option' doesn't match anything in file 'src/colors.ml'
Near pkgs/tools/misc/flitter/default.nix:55:
```
   |
55 |     description = "A Livesplit-inspired speedrunning split timer for Linux/macOS terminal";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'sexp_list' doesn't match anything in file 'src/colors.ml'
Near pkgs/tools/misc/flitter/default.nix:55:
```
   |
55 |     description = "A Livesplit-inspired speedrunning split timer for Linux/macOS terminal";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'Unix.gettimeofday' doesn't match anything in file 'src/display.ml'
Near pkgs/tools/misc/flitter/default.nix:55:
```
   |
55 |     description = "A Livesplit-inspired speedrunning split timer for Linux/macOS terminal";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'sexp_option' doesn't match anything in file 'src/display.ml'
Near pkgs/tools/misc/flitter/default.nix:55:
```
   |
55 |     description = "A Livesplit-inspired speedrunning split timer for Linux/macOS terminal";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'sexp_list' doesn't match anything in file 'src/display.ml'
Near pkgs/tools/misc/flitter/default.nix:55:
```
   |
55 |     description = "A Livesplit-inspired speedrunning split timer for Linux/macOS terminal";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'sexp_option' doesn't match anything in file 'src/duration.ml'
Near pkgs/tools/misc/flitter/default.nix:55:
```
   |
55 |     description = "A Livesplit-inspired speedrunning split timer for Linux/macOS terminal";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'sexp_list' doesn't match anything in file 'src/duration.ml'
Near pkgs/tools/misc/flitter/default.nix:55:
```
   |
55 |     description = "A Livesplit-inspired speedrunning split timer for Linux/macOS terminal";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'sexp_option' doesn't match anything in file 'src/event_loop.ml'
Near pkgs/tools/misc/flitter/default.nix:55:
```
   |
55 |     description = "A Livesplit-inspired speedrunning split timer for Linux/macOS terminal";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'sexp_list' doesn't match anything in file 'src/event_loop.ml'
Near pkgs/tools/misc/flitter/default.nix:55:
```
   |
55 |     description = "A Livesplit-inspired speedrunning split timer for Linux/macOS terminal";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'Unix.gettimeofday' doesn't match anything in file 'src/flitter.ml'
Near pkgs/tools/misc/flitter/default.nix:55:
```
   |
55 |     description = "A Livesplit-inspired speedrunning split timer for Linux/macOS terminal";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'Core_kernel' doesn't match anything in file 'src/flitter.ml'
Near pkgs/tools/misc/flitter/default.nix:55:
```
   |
55 |     description = "A Livesplit-inspired speedrunning split timer for Linux/macOS terminal";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'sexp_option' doesn't match anything in file 'src/flitter.ml'
Near pkgs/tools/misc/flitter/default.nix:55:
```
   |
55 |     description = "A Livesplit-inspired speedrunning split timer for Linux/macOS terminal";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'sexp_list' doesn't match anything in file 'src/flitter.ml'
Near pkgs/tools/misc/flitter/default.nix:55:
```
   |
55 |     description = "A Livesplit-inspired speedrunning split timer for Linux/macOS terminal";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'Unix.gettimeofday' doesn't match anything in file 'src/hotkeys.ml'
Near pkgs/tools/misc/flitter/default.nix:55:
```
   |
55 |     description = "A Livesplit-inspired speedrunning split timer for Linux/macOS terminal";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'sexp_option' doesn't match anything in file 'src/hotkeys.ml'
Near pkgs/tools/misc/flitter/default.nix:55:
```
   |
55 |     description = "A Livesplit-inspired speedrunning split timer for Linux/macOS terminal";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'sexp_list' doesn't match anything in file 'src/hotkeys.ml'
Near pkgs/tools/misc/flitter/default.nix:55:
```
   |
55 |     description = "A Livesplit-inspired speedrunning split timer for Linux/macOS terminal";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'Unix.gettimeofday' doesn't match anything in file 'src/loadsave.ml'
Near pkgs/tools/misc/flitter/default.nix:55:
```
   |
55 |     description = "A Livesplit-inspired speedrunning split timer for Linux/macOS terminal";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'sexp_option' doesn't match anything in file 'src/splits.ml'
Near pkgs/tools/misc/flitter/default.nix:55:
```
   |
55 |     description = "A Livesplit-inspired speedrunning split timer for Linux/macOS terminal";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'sexp_list' doesn't match anything in file 'src/splits.ml'
Near pkgs/tools/misc/flitter/default.nix:55:
```
   |
55 |     description = "A Livesplit-inspired speedrunning split timer for Linux/macOS terminal";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'Unix.gettimeofday' doesn't match anything in file 'src/timer_types.ml'
Near pkgs/tools/misc/flitter/default.nix:55:
```
   |
55 |     description = "A Livesplit-inspired speedrunning split timer for Linux/macOS terminal";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'Core_kernel' doesn't match anything in file 'src/timer_types.ml'
Near pkgs/tools/misc/flitter/default.nix:55:
```
   |
55 |     description = "A Livesplit-inspired speedrunning split timer for Linux/macOS terminal";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'sexp_option' doesn't match anything in file 'src/timer_types.ml'
Near pkgs/tools/misc/flitter/default.nix:55:
```
   |
55 |     description = "A Livesplit-inspired speedrunning split timer for Linux/macOS terminal";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'sexp_list' doesn't match anything in file 'src/timer_types.ml'
Near pkgs/tools/misc/flitter/default.nix:55:
```
   |
55 |     description = "A Livesplit-inspired speedrunning split timer for Linux/macOS terminal";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

home-assistant-component-tests.plugwise:

got build log for '/nix/store/ygimfc7n4m63fl935l66h2hkj90i8z10-homeassistant-test-plugwise-2022.12.6' from 'daemon'
When evaluating attribute ‘home-assistant-component-tests.plugwise’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/servers/home-assistant/default.nix:5:3:
```
  |
5 | , fetchpatch
  |   ^
```
home-assistant-component-tests.ridwell:

got build log for '/nix/store/n2750g5lgvc1lqv0bv3mwq7ch8l89w92-homeassistant-test-ridwell-2022.12.6' from 'daemon'
When evaluating attribute ‘home-assistant-component-tests.ridwell’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/servers/home-assistant/default.nix:5:3:
```
  |
5 | , fetchpatch
  |   ^
```
home-assistant-component-tests.sia:

got build log for '/nix/store/569vqs1qyfpd6mnkl4dw31rbf7jxz3aw-homeassistant-test-sia-2022.12.6' from 'daemon'
When evaluating attribute ‘home-assistant-component-tests.sia’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/servers/home-assistant/default.nix:5:3:
```
  |
5 | , fetchpatch
  |   ^
```
home-assistant-component-tests.simplisafe:

got build log for '/nix/store/h982462k24ixd9dgb53605m54kcqvncj-homeassistant-test-simplisafe-2022.12.6' from 'daemon'
When evaluating attribute ‘home-assistant-component-tests.simplisafe’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/servers/home-assistant/default.nix:5:3:
```
  |
5 | , fetchpatch
  |   ^
```
keepmenu:

got build log for '/nix/store/cb65yjgnclrvw6ld24hz9w13n1daizx1-keepmenu-1.2.2' from 'daemon'
When evaluating attribute ‘keepmenu’:
warning: unused-argument
Unused argument: `python3`.
Near pkgs/applications/misc/keepmenu/default.nix:1:25:
```
  |
1 | { lib, python3Packages, python3, xvfb-run }:
  |                         ^
```
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/misc/keepmenu/default.nix:32:
```
   |
32 |     description = "Dmenu/Rofi frontend for Keepass databases";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

mypy:

got build log for '/nix/store/irxxbkk2swll1x406ym6fsakidp11ay4-python3.10-mypy-0.991' from 'daemon'
When evaluating attribute ‘mypy’:
warning: unused-argument
Unused argument: `attrs`.
Near pkgs/development/python-modules/mypy/default.nix:4:3:
```
  |
4 | , attrs
  |   ^
```
warning: unused-argument
Unused argument: `filelock`.
Near pkgs/development/python-modules/mypy/default.nix:6:3:
```
  |
6 | , filelock
  |   ^
```
warning: unused-argument
Unused argument: `py`.
Near pkgs/development/python-modules/mypy/default.nix:10:3:
```
   |
10 | , py
   |   ^
```
warning: unused-argument
Unused argument: `pytest-forked`.
Near pkgs/development/python-modules/mypy/default.nix:11:3:
```
   |
11 | , pytest-forked
   |   ^
```
warning: unused-argument
Unused argument: `pytest-xdist`.
Near pkgs/development/python-modules/mypy/default.nix:12:3:
```
   |
12 | , pytest-xdist
   |   ^
```
warning: unused-argument
Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/mypy/default.nix:13:3:
```
   |
13 | , pytestCheckHook
   |   ^
```
warning: unused-argument
Unused argument: `python`.
Near pkgs/development/python-modules/mypy/default.nix:14:3:
```
   |
14 | , python
   |   ^
```
warning: unused-argument
Unused argument: `six`.
Near pkgs/development/python-modules/mypy/default.nix:17:3:
```
   |
17 | , six
   |   ^
```
warning: unused-argument
Unused argument: `virtualenv`.
Near pkgs/development/python-modules/mypy/default.nix:24:3:
```
   |
24 | , virtualenv
   |   ^
```
parsedmarc:

got build log for '/nix/store/s9d34j3dg5vq8pgpasn9acqzb3jj3pnz-python3.10-parsedmarc-8.2.0' from 'daemon'
When evaluating attribute ‘parsedmarc’:
warning: unused-argument
Unused argument: `python`.
Near pkgs/development/python-modules/parsedmarc/default.nix:6:3:
```
  |
6 | , python
  |   ^
```
portmod:

got build log for '/nix/store/2gdb04xns6bmbw6p74jxxnz9nxmasnxv-portmod-2.1.0' from 'daemon'
When evaluating attribute ‘portmod’:
warning: unused-argument
Unused argument: `callPackage`.
Near pkgs/games/portmod/default.nix:4:3:
```
  |
4 | , callPackage
  |   ^
```
warning: unused-argument
Unused argument: `fetchurl`.
Near pkgs/games/portmod/default.nix:6:3:
```
  |
6 | , fetchurl
  |   ^
```
warning: unused-argument
Unused argument: `fetchzip`.
Near pkgs/games/portmod/default.nix:7:3:
```
  |
7 | , fetchzip
  |   ^
```
warning: unused-argument
Unused argument: `jre`.
Near pkgs/games/portmod/default.nix:10:3:
```
   |
10 | , jre
   |   ^
```
warning: unused-argument
Unused argument: `makeWrapper`.
Near pkgs/games/portmod/default.nix:11:3:
```
   |
11 | , makeWrapper
   |   ^
```
warning: unused-argument
Unused argument: `perlPackages`.
Near pkgs/games/portmod/default.nix:13:3:
```
   |
13 | , perlPackages
   |   ^
```
python310Packages.awkward-cpp:

got build log for '/nix/store/7k382jypil0bxwa4xjgj9qgpd6nj6qpc-python3.10-awkward-cpp-2' from 'daemon'
When evaluating attribute ‘python310Packages.awkward-cpp’:
warning: unused-argument
Unused argument: `typing-extensions`.
Near pkgs/development/python-modules/awkward-cpp/default.nix:9:3:
```
  |
9 | , typing-extensions
  |   ^
```
python310Packages.cairo-lang:

got build log for '/nix/store/7zciskc8di15paq3fxpfvb1jida1d0hk-python3.10-cairo-lang-0.10.0' from 'daemon'
When evaluating attribute ‘python310Packages.cairo-lang’:
warning: unused-argument
Unused argument: `pytest`.
Near pkgs/development/python-modules/cairo-lang/default.nix:20:3:
```
   |
20 | , pytest
   |   ^
```
python310Packages.cattrs:

got build log for '/nix/store/s9bf4xkxp3m0ms4mbgh0y9cxqx0f1sa8-python3.10-cattrs-22.2.0' from 'daemon'
When evaluating attribute ‘python310Packages.cattrs’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'orjson = "^3.5.2"' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/cattrs/default.nix:95:
```
   |
95 |     description = "Python custom class converters for attrs";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '[tool.poetry.group.dev.dependencies]' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/cattrs/default.nix:95:
```
   |
95 |     description = "Python custom class converters for attrs";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python310Packages.cirq:

got build log for '/nix/store/41da3y2ryiww59183snabny2zfqkp613-python3.10-cirq-1.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.cirq’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/cirq-core/default.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
python310Packages.cirq-rigetti:

got build log for '/nix/store/kjjs70vf5jkdsvxiv8qiysjix3qyv80g-python3.10-cirq-rigetti-1.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.cirq-rigetti’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/cirq-core/default.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'attrs~=20.3.0' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'certifi~=2021.5.30' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'h11~=0.9.0' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'httpcore~=0.11.1' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'httpx~=0.15.5' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'idna~=2.10' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'pyjwt~=1.7.1' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'qcs-api-client~=0.8.0' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'iso8601~=0.1.14' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'rfc3986~=1.5.0' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'pyquil~=3.0.0' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'pydantic~=1.8.2' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python310Packages.django-stubs:

got build log for '/nix/store/q11143xh5cga9mx5k66dh1igvajc2f2w-python3.10-django-stubs-1.12.0' from 'daemon'
When evaluating attribute ‘python310Packages.django-stubs’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/django-stubs/default.nix:33:
```
   |
33 |     description = "PEP-484 stubs for Django";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

python310Packages.duckdb:

got build log for '/nix/store/9zwnb3afsrry7fpykgk1phh4sz2ahbbr-python3.10-duckdb-0.6.1' from 'daemon'
When evaluating attribute ‘python310Packages.duckdb’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/duckdb/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
python310Packages.fingerprints:

got build log for '/nix/store/4q8cbb7hrn0447xnghmgbj2h29j0q0nf-python3.10-fingerprints-1.0.3' from 'daemon'
When evaluating attribute ‘python310Packages.fingerprints’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.040s’
Near pkgs/development/python-modules/fingerprints/default.nix:37:
```
   |
37 |     description = "A library to generate entity fingerprints";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

python310Packages.ibis-framework:

got build log for '/nix/store/0yi8lbnr3yfzkpddk3khd6jj8vmzv2m1-python3.10-ibis-framework-3.2.0' from 'daemon'
When evaluating attribute ‘python310Packages.ibis-framework’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/ibis-framework/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
warning: unused-argument
Unused argument: `python`.
Near pkgs/development/python-modules/ibis-framework/default.nix:36:3:
```
   |
36 | , python
   |   ^
```
python310Packages.ics:

got build log for '/nix/store/c1i2yxhdypacflrmsdhx63imgl4cwmf8-python3.10-ics-0.7.2' from 'daemon'
When evaluating attribute ‘python310Packages.ics’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'arrow>=0.11,<0.15' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/ics/default.nix:50:
```
   |
50 |     description = "Pythonic and easy iCalendar library (RFC 5545)";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python310Packages.msal-extensions:

got build log for '/nix/store/nkclgd90lxzc4qn4psjpc4v0b9rc4sal-python3.10-msal-extensions-1.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.msal-extensions’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'portalocker~=1.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/msal-extensions/default.nix:38:
```
   |
38 |     description = "The Microsoft Authentication Library Extensions (MSAL-Extensions) for Python";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python310Packages.napari-npe2:

got build log for '/nix/store/6ym99dp109hx8z7wcx7ww5y0s263j5m3-python3.10-napari-npe2-0.6.1' from 'daemon'
When evaluating attribute ‘python310Packages.napari-npe2’:
warning: unused-argument
Unused argument: `psygnal`.
Near pkgs/development/python-modules/napari-npe2/default.nix:8:3:
```
  |
8 | , psygnal
  |   ^
```
python310Packages.pylama:

got build log for '/nix/store/3fsniny2j00v75bb9qkg4fv7sspjpbi9-python3.10-pylama-8.4.1' from 'daemon'
When evaluating attribute ‘python310Packages.pylama’:
warning: unused-argument
Unused argument: `isort`.
Near pkgs/development/python-modules/pylama/default.nix:14:3:
```
   |
14 | , isort
   |   ^
```
python310Packages.pyls-flake8:

got build log for '/nix/store/83bwv1nirfrdj9v9xzjgj09bmsircfqz-python3.10-pyls-flake8-0.4.0' from 'daemon'
When evaluating attribute ‘python310Packages.pyls-flake8’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pyls-flake8/default.nix:25:
```
   |
25 |     description = "A Flake8 plugin for the Python LSP Server.";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

python310Packages.pyquil:

got build log for '/nix/store/2r7w7m1w3x4izfc4rqpjj450v4a6jwm0-python3.10-pyquil-3.3.2' from 'daemon'
When evaluating attribute ‘python310Packages.pyquil’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'qcs-api-client = ">=0.8.1,<0.21.0"' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/pyquil/default.nix:103:
```
    |
103 |     description = "Python library for creating Quantum Instruction Language (Quil) programs";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python310Packages.scancode-toolkit:

got build log for '/nix/store/rky56v9r7458ngsjc6cvaf9a42x5z1dd-python3.10-scancode-toolkit-31.1.1' from 'daemon'
When evaluating attribute ‘python310Packages.scancode-toolkit’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'pluggy >= 0.12.0, < 1.0' doesn't match anything in file 'setup.cfg'
Near pkgs/development/python-modules/scancode-toolkit/default.nix:159:
```
    |
159 |     description = "Tool to scan code for license, copyright, package and their documented dependencies and other interesting facts";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'license_expression >= 21.6.14' doesn't match anything in file 'setup.cfg'
Near pkgs/development/python-modules/scancode-toolkit/default.nix:159:
```
    |
159 |     description = "Tool to scan code for license, copyright, package and their documented dependencies and other interesting facts";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'intbitset >= 2.3.0,  < 3.0' doesn't match anything in file 'setup.cfg'
Near pkgs/development/python-modules/scancode-toolkit/default.nix:159:
```
    |
159 |     description = "Tool to scan code for license, copyright, package and their documented dependencies and other interesting facts";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python310Packages.setuptools-lint:

got build log for '/nix/store/7g2yql1nhwzf1vxz5j9zy8kbcwqkqski-python3.10-setuptools-lint-0.6.0' from 'daemon'
When evaluating attribute ‘python310Packages.setuptools-lint’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/setuptools-lint/default.nix:15:
```
   |
15 |     description = "Package to expose pylint as a lint command into setup.py";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

python310Packages.simplisafe-python:

got build log for '/nix/store/r5acfrbw3lgi394x86mxrc59prxx3l03-python3.10-simplisafe-python-2022.12.0' from 'daemon'
When evaluating attribute ‘python310Packages.simplisafe-python’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'docutils = "<0.18"' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/simplisafe-python/default.nix:84:
```
   |
84 |     description = "Python library the SimpliSafe API";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python310Packages.zimports:

got build log for '/nix/store/rwp4qr6id91wddh83b7c5zcj7y8ki3zh-python3.10-zimports-0.6.0' from 'daemon'
When evaluating attribute ‘python310Packages.zimports’:
warning: unused-argument
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/zimports/default.nix:2:3:
```
  |
2 | , isPy3k
  |   ^
```
python39Packages.awkward-cpp:

got build log for '/nix/store/27dnzpwvc5hdgyjsrl1rq92b3cgzlg34-python3.9-awkward-cpp-2' from 'daemon'
When evaluating attribute ‘python39Packages.awkward-cpp’:
warning: unused-argument
Unused argument: `typing-extensions`.
Near pkgs/development/python-modules/awkward-cpp/default.nix:9:3:
```
  |
9 | , typing-extensions
  |   ^
```
python39Packages.cairo-lang:

got build log for '/nix/store/7r40v12ixwy4cx9jfpl98lv4z65z6arr-python3.9-cairo-lang-0.10.0' from 'daemon'
When evaluating attribute ‘python39Packages.cairo-lang’:
warning: unused-argument
Unused argument: `pytest`.
Near pkgs/development/python-modules/cairo-lang/default.nix:20:3:
```
   |
20 | , pytest
   |   ^
```
python39Packages.cattrs:

got build log for '/nix/store/2cy72xdnz50ah73pc6zf5kdck8z4qif2-python3.9-cattrs-22.2.0' from 'daemon'
When evaluating attribute ‘python39Packages.cattrs’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'orjson = "^3.5.2"' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/cattrs/default.nix:95:
```
   |
95 |     description = "Python custom class converters for attrs";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '[tool.poetry.group.dev.dependencies]' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/cattrs/default.nix:95:
```
   |
95 |     description = "Python custom class converters for attrs";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python39Packages.cirq:

got build log for '/nix/store/2y5v51y6afkakmaxn8404srq370kjypz-python3.9-cirq-1.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.cirq’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/cirq-core/default.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
python39Packages.cirq-rigetti:

got build log for '/nix/store/bx1a8xwxml62b3m6nnlg57mm90bhlmi1-python3.9-cirq-rigetti-1.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.cirq-rigetti’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'attrs~=20.3.0' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'certifi~=2021.5.30' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'h11~=0.9.0' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'httpcore~=0.11.1' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'httpx~=0.15.5' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'idna~=2.10' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'pyjwt~=1.7.1' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'qcs-api-client~=0.8.0' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'iso8601~=0.1.14' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'rfc3986~=1.5.0' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'pyquil~=3.0.0' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'pydantic~=1.8.2' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/cirq-core/default.nix:97:
```
   |
97 |     description = "Framework for creating, editing, and invoking Noisy Intermediate Scale Quantum (NISQ) circuits";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/cirq-core/default.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
python39Packages.django-stubs:

got build log for '/nix/store/7qzk70m7bwznlkjsh3y3pwd5a0kiq1wc-python3.9-django-stubs-1.12.0' from 'daemon'
When evaluating attribute ‘python39Packages.django-stubs’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/django-stubs/default.nix:33:
```
   |
33 |     description = "PEP-484 stubs for Django";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

python39Packages.duckdb:

got build log for '/nix/store/xw5zsnxcjj7agvdk4b675a9kgggb5n57-python3.9-duckdb-0.6.1' from 'daemon'
When evaluating attribute ‘python39Packages.duckdb’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/duckdb/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
python39Packages.fingerprints:

got build log for '/nix/store/3n5gps257iimq11hncb6qjqdsi94pifa-python3.9-fingerprints-1.0.3' from 'daemon'
When evaluating attribute ‘python39Packages.fingerprints’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.183s’
Near pkgs/development/python-modules/fingerprints/default.nix:37:
```
   |
37 |     description = "A library to generate entity fingerprints";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

python39Packages.ibis-framework:

got build log for '/nix/store/9vsbvpfdgg63gqwq1vm7zs8lhmk50hmy-python3.9-ibis-framework-3.2.0' from 'daemon'
When evaluating attribute ‘python39Packages.ibis-framework’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/ibis-framework/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
warning: unused-argument
Unused argument: `python`.
Near pkgs/development/python-modules/ibis-framework/default.nix:36:3:
```
   |
36 | , python
   |   ^
```
python39Packages.msal-extensions:

got build log for '/nix/store/nvz3samm6p7k681ph25x1w5hcqbi5rg1-python3.9-msal-extensions-1.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.msal-extensions’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'portalocker~=1.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/msal-extensions/default.nix:38:
```
   |
38 |     description = "The Microsoft Authentication Library Extensions (MSAL-Extensions) for Python";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python39Packages.mypy:

got build log for '/nix/store/c9b0ncjmgbv0gkq6dvdixg7hflgl1cj9-python3.9-mypy-0.991' from 'daemon'
When evaluating attribute ‘python39Packages.mypy’:
warning: unused-argument
Unused argument: `attrs`.
Near pkgs/development/python-modules/mypy/default.nix:4:3:
```
  |
4 | , attrs
  |   ^
```
warning: unused-argument
Unused argument: `filelock`.
Near pkgs/development/python-modules/mypy/default.nix:6:3:
```
  |
6 | , filelock
  |   ^
```
warning: unused-argument
Unused argument: `py`.
Near pkgs/development/python-modules/mypy/default.nix:10:3:
```
   |
10 | , py
   |   ^
```
warning: unused-argument
Unused argument: `pytest-forked`.
Near pkgs/development/python-modules/mypy/default.nix:11:3:
```
   |
11 | , pytest-forked
   |   ^
```
warning: unused-argument
Unused argument: `pytest-xdist`.
Near pkgs/development/python-modules/mypy/default.nix:12:3:
```
   |
12 | , pytest-xdist
   |   ^
```
warning: unused-argument
Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/mypy/default.nix:13:3:
```
   |
13 | , pytestCheckHook
   |   ^
```
warning: unused-argument
Unused argument: `python`.
Near pkgs/development/python-modules/mypy/default.nix:14:3:
```
   |
14 | , python
   |   ^
```
warning: unused-argument
Unused argument: `six`.
Near pkgs/development/python-modules/mypy/default.nix:17:3:
```
   |
17 | , six
   |   ^
```
warning: unused-argument
Unused argument: `virtualenv`.
Near pkgs/development/python-modules/mypy/default.nix:24:3:
```
   |
24 | , virtualenv
   |   ^
```
python39Packages.napari-npe2:

got build log for '/nix/store/67swkgb60fc8amc7vxqhbj2a8pdy0grp-python3.9-napari-npe2-0.6.1' from 'daemon'
When evaluating attribute ‘python39Packages.napari-npe2’:
warning: unused-argument
Unused argument: `psygnal`.
Near pkgs/development/python-modules/napari-npe2/default.nix:8:3:
```
  |
8 | , psygnal
  |   ^
```
python39Packages.parsedmarc:

got build log for '/nix/store/iz9gsvi6yysh457as1n00n0vp77005zk-python3.9-parsedmarc-8.2.0' from 'daemon'
When evaluating attribute ‘python39Packages.parsedmarc’:
warning: unused-argument
Unused argument: `python`.
Near pkgs/development/python-modules/parsedmarc/default.nix:6:3:
```
  |
6 | , python
  |   ^
```
python39Packages.pylama:

got build log for '/nix/store/wnf6n3kd4081gfhjjy2yc6xa20bkzyrj-python3.9-pylama-8.4.1' from 'daemon'
When evaluating attribute ‘python39Packages.pylama’:
warning: unused-argument
Unused argument: `isort`.
Near pkgs/development/python-modules/pylama/default.nix:14:3:
```
   |
14 | , isort
   |   ^
```
python39Packages.pyls-flake8:

got build log for '/nix/store/hwdg2yg6f8v35zjrjyq5rc1y9g0i0vd0-python3.9-pyls-flake8-0.4.0' from 'daemon'
When evaluating attribute ‘python39Packages.pyls-flake8’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pyls-flake8/default.nix:25:
```
   |
25 |     description = "A Flake8 plugin for the Python LSP Server.";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

python39Packages.pyquil:

got build log for '/nix/store/lmy10jj77gxhxvvdifgg4hz7gcw6fjrc-python3.9-pyquil-3.3.2' from 'daemon'
When evaluating attribute ‘python39Packages.pyquil’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'qcs-api-client = ">=0.8.1,<0.21.0"' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/pyquil/default.nix:103:
```
    |
103 |     description = "Python library for creating Quantum Instruction Language (Quil) programs";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python39Packages.scancode-toolkit:

got build log for '/nix/store/khsdwh0dyn3jnf4qnsc11glb1g571n28-python3.9-scancode-toolkit-31.1.1' from 'daemon'
When evaluating attribute ‘python39Packages.scancode-toolkit’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'pluggy >= 0.12.0, < 1.0' doesn't match anything in file 'setup.cfg'
Near pkgs/development/python-modules/scancode-toolkit/default.nix:159:
```
    |
159 |     description = "Tool to scan code for license, copyright, package and their documented dependencies and other interesting facts";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'license_expression >= 21.6.14' doesn't match anything in file 'setup.cfg'
Near pkgs/development/python-modules/scancode-toolkit/default.nix:159:
```
    |
159 |     description = "Tool to scan code for license, copyright, package and their documented dependencies and other interesting facts";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'intbitset >= 2.3.0,  < 3.0' doesn't match anything in file 'setup.cfg'
Near pkgs/development/python-modules/scancode-toolkit/default.nix:159:
```
    |
159 |     description = "Tool to scan code for license, copyright, package and their documented dependencies and other interesting facts";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python39Packages.setuptools-lint:

got build log for '/nix/store/x1ia3v5mv46l4g466grlcrw99jvhqgxk-python3.9-setuptools-lint-0.6.0' from 'daemon'
When evaluating attribute ‘python39Packages.setuptools-lint’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/setuptools-lint/default.nix:15:
```
   |
15 |     description = "Package to expose pylint as a lint command into setup.py";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

python39Packages.simplisafe-python:

got build log for '/nix/store/i4zqhbn3pgj407vv2665rdzgm7yayl0n-python3.9-simplisafe-python-2022.12.0' from 'daemon'
When evaluating attribute ‘python39Packages.simplisafe-python’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'docutils = "<0.18"' doesn't match anything in file 'pyproject.toml'
Near pkgs/development/python-modules/simplisafe-python/default.nix:84:
```
   |
84 |     description = "Python library the SimpliSafe API";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python39Packages.spyder:

got build log for '/nix/store/n7lr19pmdifhzc0a5djcs9f9q2i3hn6j-python3.9-spyder-5.4.0' from 'daemon'
When evaluating attribute ‘python39Packages.spyder’:
warning: unused-argument
Unused argument: `flake8`.
Near pkgs/development/python-modules/spyder/default.nix:11:3:
```
   |
11 | , flake8
   |   ^
```
warning: unused-argument
Unused argument: `mccabe`.
Near pkgs/development/python-modules/spyder/default.nix:17:3:
```
   |
17 | , mccabe
   |   ^
```
warning: unused-argument
Unused argument: `pylint`.
Near pkgs/development/python-modules/spyder/default.nix:23:3:
```
   |
23 | , pylint
   |   ^
```
warning: unused-argument
Unused argument: `pycodestyle`.
Near pkgs/development/python-modules/spyder/default.nix:32:3:
```
   |
32 | , pycodestyle
   |   ^
```
python39Packages.zimports:

got build log for '/nix/store/rwsdvk8jppv6kg31l9i3y40k1j213sk0-python3.9-zimports-0.6.0' from 'daemon'
When evaluating attribute ‘python39Packages.zimports’:
warning: unused-argument
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/zimports/default.nix:2:3:
```
  |
2 | , isPy3k
  |   ^
```
spyder:

got build log for '/nix/store/fkp934mj84v8mf95x542mmnkggfsvnsg-python3.10-spyder-5.4.0' from 'daemon'
When evaluating attribute ‘spyder’:
warning: unused-argument
Unused argument: `flake8`.
Near pkgs/development/python-modules/spyder/default.nix:11:3:
```
   |
11 | , flake8
   |   ^
```
warning: unused-argument
Unused argument: `mccabe`.
Near pkgs/development/python-modules/spyder/default.nix:17:3:
```
   |
17 | , mccabe
   |   ^
```
warning: unused-argument
Unused argument: `pylint`.
Near pkgs/development/python-modules/spyder/default.nix:23:3:
```
   |
23 | , pylint
   |   ^
```
warning: unused-argument
Unused argument: `pycodestyle`.
Near pkgs/development/python-modules/spyder/default.nix:32:3:
```
   |
32 | , pycodestyle
   |   ^
```
tests.testers.nixosTest-example:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

vimPlugins.vim-isort:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

got build log for '/nix/store/c0xydwnx31m43ckcqj0nnsnram0vb6vb-vimplugin-vim-isort-2020-08-14' from 'daemon'
When evaluating attribute ‘vimPlugins.vim-isort’:
warning: unused-argument
Unused argument: `lib`.
Near pkgs/applications/editors/vim/plugins/generated.nix:2:3:
```
  |
2 | { lib, buildVimPluginFrom2Nix, buildNeovimPluginFrom2Nix, fetchFromGitHub, fetchgit }:
  |   ^
```
vscode-extensions.ms-python.python:

got build log for '/nix/store/w2mg2f4y7qx78hiv38qhb243mapafi43-vscode-extension-ms-python-python-2022.19.13351014' from 'daemon'
When evaluating attribute ‘vscode-extensions.ms-python.python’:
warning: name-and-version
Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/applications/editors/vscode/extensions/vscode-utils.nix:26:5:
```
   |
26 |     name = "vscode-extension-${name}";
   |     ^
```
Near pkgs/applications/editors/vscode/extensions/vscode-utils.nix:62:5:
```
   |
62 |     version = mktplcRef.version;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md
