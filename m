From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chickenPackages: turn into scope, update
Date: Wed, 30 Aug 2023 23:04:57 +0000
Message-ID: <249982.c1699966360@nixpkgs.nixlore.dev>
In-Reply-To: <249982@nixpkgs.nixlore.dev>
References: <249982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249982#issuecomment-1699966360
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 249982` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  23 packages marked as broken and skipped:

- chickenPackages_5.chickenEggs.chickadee
- chickenPackages_5.chickenEggs.dust
- chickenPackages_5.chickenEggs.espeak
- chickenPackages_5.chickenEggs.hyde
- chickenPackages_5.chickenEggs.hypergiant
- chickenPackages_5.chickenEggs.ipfs
- chickenPackages_5.chickenEggs.kiwi
- chickenPackages_5.chickenEggs.lowdown
- chickenPackages_5.chickenEggs.lsp-server
- chickenPackages_5.chickenEggs.markdown-svnwiki
- chickenPackages_5.chickenEggs.pandoc
- chickenPackages_5.chickenEggs.parley
- chickenPackages_5.chickenEggs.pseudo-meta-egg-info
- chickenPackages_5.chickenEggs.pthreads
- chickenPackages_5.chickenEggs.qwiki
- chickenPackages_5.chickenEggs.sourcehut
- chickenPackages_5.chickenEggs.sq
- chickenPackages_5.chickenEggs.sqlite3pth
- chickenPackages_5.chickenEggs.svnwiki2html
- chickenPackages_5.chickenEggs.topham
- chickenPackages_5.chickenEggs.transducers
- chickenPackages_5.chickenEggs.transmission
- chickenPackages_5.chickenEggs.webview

  4 packages failed to build:

- chickenPackages_5.chickenEggs.socket
- chickenPackages_5.chickenEggs.spiffy-cgi-handlers
- chickenPackages_5.chickenEggs.tcp6
- chickenPackages_5.chickenEggs.udp6

  89 packages built:

- chickenPackages_5.chickenEggs.amqp
- chickenPackages_5.chickenEggs.apropos
- chickenPackages_5.chickenEggs.awful
- chickenPackages_5.chickenEggs.awful-postgresql
- chickenPackages_5.chickenEggs.awful-salmonella-tar
- chickenPackages_5.chickenEggs.awful-sql-de-lite
- chickenPackages_5.chickenEggs.awful-sqlite3
- chickenPackages_5.chickenEggs.awful-sse
- chickenPackages_5.chickenEggs.awful-ssl
- chickenPackages_5.chickenEggs.awful-static-pages
- chickenPackages_5.chickenEggs.bitwise-utils
- chickenPackages_5.chickenEggs.breadline
- chickenPackages_5.chickenEggs.brev
- chickenPackages_5.chickenEggs.cairo
- chickenPackages_5.chickenEggs.chicken-update
- chickenPackages_5.chickenEggs.clojurian
- chickenPackages_5.chickenEggs.clucker
- chickenPackages_5.chickenEggs.comic-snarfer
- chickenPackages_5.chickenEggs.concurrent-native-callbacks
- chickenPackages_5.chickenEggs.dbus
- chickenPackages_5.chickenEggs.directory-utils
- chickenPackages_5.chickenEggs.dot-locking
- chickenPackages_5.chickenEggs.estraier-client
- chickenPackages_5.chickenEggs.ezd
- chickenPackages_5.chickenEggs.fcp
- chickenPackages_5.chickenEggs.forcible
- chickenPackages_5.chickenEggs.fuse
- chickenPackages_5.chickenEggs.gemini
- chickenPackages_5.chickenEggs.gemini-client
- chickenPackages_5.chickenEggs.geminih
- chickenPackages_5.chickenEggs.gemrefinder
- chickenPackages_5.chickenEggs.gochan
- chickenPackages_5.chickenEggs.hash-trie
- chickenPackages_5.chickenEggs.heap-o-rama
- chickenPackages_5.chickenEggs.henrietta-cache
- chickenPackages_5.chickenEggs.hopefully
- chickenPackages_5.chickenEggs.http-client
- chickenPackages_5.chickenEggs.http-session
- chickenPackages_5.chickenEggs.inotify
- chickenPackages_5.chickenEggs.json-rpc
- chickenPackages_5.chickenEggs.list-utils
- chickenPackages_5.chickenEggs.mailbox
- chickenPackages_5.chickenEggs.micro-benchmark
- chickenPackages_5.chickenEggs.micro-stats
- chickenPackages_5.chickenEggs.minissh
- chickenPackages_5.chickenEggs.nanomsg
- chickenPackages_5.chickenEggs.nrepl
- chickenPackages_5.chickenEggs.oauth
- chickenPackages_5.chickenEggs.openssl
- chickenPackages_5.chickenEggs.pastiche
- chickenPackages_5.chickenEggs.pigeon-hole
- chickenPackages_5.chickenEggs.protobuf
- chickenPackages_5.chickenEggs.remote-mailbox
- chickenPackages_5.chickenEggs.rlimit
- chickenPackages_5.chickenEggs.s9fes-char-graphics
- chickenPackages_5.chickenEggs.scsh-process
- chickenPackages_5.chickenEggs.sequences-utils
- chickenPackages_5.chickenEggs.simple-timer
- chickenPackages_5.chickenEggs.spiffy
- chickenPackages_5.chickenEggs.spiffy-cookies
- chickenPackages_5.chickenEggs.spiffy-directory-listing
- chickenPackages_5.chickenEggs.spiffy-request-vars
- chickenPackages_5.chickenEggs.spiffy-sexpr-log
- chickenPackages_5.chickenEggs.spiffy-uri-match
- chickenPackages_5.chickenEggs.sql-de-lite
- chickenPackages_5.chickenEggs.sqlite3
- chickenPackages_5.chickenEggs.srfi-146
- chickenPackages_5.chickenEggs.srfi-18
- chickenPackages_5.chickenEggs.srfi-180
- chickenPackages_5.chickenEggs.srfi-19
- chickenPackages_5.chickenEggs.srfi-216
- chickenPackages_5.chickenEggs.srfi-27
- chickenPackages_5.chickenEggs.srfi-29
- chickenPackages_5.chickenEggs.srfi-60
- chickenPackages_5.chickenEggs.srfi-67
- chickenPackages_5.chickenEggs.srfi-74
- chickenPackages_5.chickenEggs.srfi-94
- chickenPackages_5.chickenEggs.svgpath
- chickenPackages_5.chickenEggs.synch
- chickenPackages_5.chickenEggs.tcp-server
- chickenPackages_5.chickenEggs.test-new-egg
- chickenPackages_5.chickenEggs.thread-utils
- chickenPackages_5.chickenEggs.timed-resource
- chickenPackages_5.chickenEggs.udp
- chickenPackages_5.chickenEggs.uuid-lib
- chickenPackages_5.chickenEggs.ws-client
- chickenPackages_5.chickenEggs.xml-rpc
- chickenPackages_5.chickenEggs.zmq
- chickenPackages_5.chickenEggs.zshbrev
