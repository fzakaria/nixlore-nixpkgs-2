From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Common Lisp packages updated
Date: Mon, 10 May 2021 16:33:47 +0000
Message-ID: <122466.c836931494@nixpkgs.nixlore.dev>
In-Reply-To: <122466@nixpkgs.nixlore.dev>
References: <122466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122466#issuecomment-836931494
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122466` at 3fde66cd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- clfswm
- stumpwm
- stumpwm-git

  198 packages built successfully:

- lispPackages._3bmd
- lispPackages._3bmd-ext-code-blocks
- lispPackages.access
- lispPackages.alexandria
- lispPackages.arnesi
- lispPackages.babel
- lispPackages.bordeaux-threads
- lispPackages.buildnode
- lispPackages.buildnode-xhtml
- lispPackages.calispel
- lispPackages.caveman
- lispPackages.cffi
- lispPackages.cffi-grovel
- lispPackages.cffi-toolchain
- lispPackages.cffi-uffi-compat
- lispPackages.chanl
- lispPackages.circular-streams
- lispPackages.cl-annot
- lispPackages.cl-ansi-text
- lispPackages.cl-async (lispPackages.cl-async-base ,lispPackages.cl-async-util)
- lispPackages.cl-async-repl
- lispPackages.cl-async-ssl
- lispPackages.cl-cffi-gtk
- lispPackages.cl-cffi-gtk-cairo
- lispPackages.cl-cffi-gtk-gdk
- lispPackages.cl-cffi-gtk-gdk-pixbuf
- lispPackages.cl-cffi-gtk-gio
- lispPackages.cl-cffi-gtk-glib
- lispPackages.cl-cffi-gtk-gobject
- lispPackages.cl-cffi-gtk-pango
- lispPackages.cl-change-case
- lispPackages.cl-cli
- lispPackages.cl-colors
- lispPackages.cl-colors2
- lispPackages.cl-containers
- lispPackages.cl-cookie
- lispPackages.cl-csv
- lispPackages.cl-dbi
- lispPackages.cl-fad
- lispPackages.cl-fuse
- lispPackages.cl-fuse-meta-fs
- lispPackages.cl-gobject-introspection
- lispPackages.cl-hooks
- lispPackages.cl-json
- lispPackages.cl-l10n
- lispPackages.cl-libuv
- lispPackages.cl-locale
- lispPackages.cl-mysql
- lispPackages.cl-postgres (lispPackages.cl-postgres_slash_tests)
- lispPackages.cl-postgres_plus_local-time
- lispPackages.cl-prevalence
- lispPackages.cl-project
- lispPackages.cl-protobufs
- lispPackages.cl-reexport
- lispPackages.cl-slice
- lispPackages.cl-smtp
- lispPackages.cl-syntax-annot
- lispPackages.cl-syslog
- lispPackages.cl-test-more
- lispPackages.cl-typesetting
- lispPackages.cl-webkit2
- lispPackages.cl-xmlspam
- lispPackages.cl_plus_ssl
- lispPackages.clack
- lispPackages.clack-handler-hunchentoot
- lispPackages.clack-socket
- lispPackages.clack-test
- lispPackages.clack-v1-compat
- lispPackages.clfswm
- lispPackages.closer-mop
- lispPackages.closure-common
- lispPackages.closure-html
- lispPackages.clss
- lispPackages.clx
- lispPackages.clx-truetype
- lispPackages.collectors
- lispPackages.colorize
- lispPackages.css-selectors
- lispPackages.css-selectors-simple-tree
- lispPackages.css-selectors-stp
- lispPackages.cxml (lispPackages.cxml_slash_test)
- lispPackages.cxml-stp
- lispPackages.dbd-mysql
- lispPackages.dbd-postgres
- lispPackages.dbd-sqlite3
- lispPackages.dbi
- lispPackages.dbi-test
- lispPackages.dbus
- lispPackages.dexador
- lispPackages.djula
- lispPackages.do-urlencode
- lispPackages.drakma
- lispPackages.eager-future2
- lispPackages.enchant
- lispPackages.esrap
- lispPackages.esrap-peg
- lispPackages.external-program
- lispPackages.fare-mop
- lispPackages.fare-quasiquote-extras
- lispPackages.fare-quasiquote-optima
- lispPackages.fast-http
- lispPackages.fast-io
- lispPackages.fiasco
- lispPackages.file-attributes
- lispPackages.fiveam
- lispPackages.gettext
- lispPackages.http-body
- lispPackages.hu_dot_dwim_dot_stefil
- lispPackages.hunchentoot
- lispPackages.idna
- lispPackages.ieee-floats
- lispPackages.inferior-shell
- lispPackages.iolib
- lispPackages.iolib_dot_asdf
- lispPackages.iolib_dot_base
- lispPackages.iolib_dot_common-lisp
- lispPackages.iolib_dot_conf
- lispPackages.iolib_dot_grovel
- lispPackages.ironclad
- lispPackages.jonathan
- lispPackages.jpl-queues
- lispPackages.lack
- lispPackages.lack-util
- lispPackages.let-plus
- lispPackages.lev
- lispPackages.lfarm-client
- lispPackages.lfarm-common
- lispPackages.lfarm-server
- lispPackages.lfarm-ssl
- lispPackages.lisp-namespace
- lispPackages.lisp-unit2
- lispPackages.local-time
- lispPackages.log4cl
- lispPackages.lparallel
- lispPackages.lquery
- lispPackages.marshal
- lispPackages.mgl-pax
- lispPackages.moptilities
- lispPackages.more-conditions
- lispPackages.myway
- lispPackages.nyxt
- lispPackages.optima
- lispPackages.osicat
- lispPackages.parser-combinators
- lispPackages.parser_dot_common-rules
- lispPackages.pcall
- lispPackages.pcall-queue
- lispPackages.plump
- lispPackages.postmodern
- lispPackages.proc-parse
- lispPackages.prove
- lispPackages.query-fs
- lispPackages.quicklisp
- lispPackages.quicklisp-to-nix
- lispPackages.quicklisp-to-nix-system-info
- lispPackages.quri
- lispPackages.rove
- lispPackages.s-sql (lispPackages.s-sql_slash_tests)
- lispPackages.s-sysdeps
- lispPackages.serapeum
- lispPackages.simple-date (lispPackages.simple-date_slash_postgres-glue)
- lispPackages.simple-tasks
- lispPackages.split-sequence
- lispPackages.sqlite
- lispPackages.static-vectors
- lispPackages.stefil
- lispPackages.str
- lispPackages.stumpwm
- lispPackages.swap-bytes
- lispPackages.symbol-munger
- lispPackages.trivia
- lispPackages.trivia_dot_balland2006
- lispPackages.trivia_dot_level0
- lispPackages.trivia_dot_level1
- lispPackages.trivia_dot_level2
- lispPackages.trivia_dot_quasiquote
- lispPackages.trivia_dot_trivial
- lispPackages.trivial-features
- lispPackages.trivial-file-size
- lispPackages.trivial-main-thread
- lispPackages.trivial-utf-8
- lispPackages.trivial-with-current-source-form
- lispPackages.type-i
- lispPackages.uax-15
- lispPackages.usocket
- lispPackages.usocket-server
- lispPackages.utilities_dot_print-items
- lispPackages.utilities_dot_print-tree
- lispPackages.uuid
- lispPackages.woo
- lispPackages.wookie
- lispPackages.xembed
- lispPackages.xkeyboard
- lispPackages.xml_dot_location
- lispPackages.xmls
- lispPackages.xpath (lispPackages.xpath_slash_test)
- lispPackages.yason
- nyxt

  8 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/lisp-modules/lisp-packages.nix:64:5:
```
   |
64 |     buildDependencies = [sbcl quicklisp-to-nix-system-info];
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/lisp-modules/lisp-packages.nix:74:5:
```
   |
74 |     installPhase = ''
   |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/lisp-modules/lisp-packages.nix:44:5:
```
   |
44 |     buildInputs = [
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/lisp-modules/lisp-packages.nix:71:5:
```
   |
71 |     buildPhase = ''
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/lisp-modules/lisp-packages.nix:53:5:
```
   |
53 |     installPhase = ''
   |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/lisp-modules/lisp-packages.nix:64:5:
```
   |
64 |     buildDependencies = [sbcl quicklisp-to-nix-system-info];
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/lisp-modules/lisp-packages.nix:50:5:
```
   |
50 |     buildPhase = ''
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/lisp-modules/lisp-packages.nix:44:5:
```
   |
44 |     buildInputs = [
   |     ^
```
