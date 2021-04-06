From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby_3_0: 3.0.0 -> 3.0.1
Date: Tue, 06 Apr 2021 20:49:47 +0000
Message-ID: <118684.c814431284@nixpkgs.nixlore.dev>
In-Reply-To: <118684@nixpkgs.nixlore.dev>
References: <118684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118684#issuecomment-814431284
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118684` at 7ed8d11d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- rubyPackages_3_0.gtk2 <https://gist.github.com/96df86b256f506513f609f7f01d8ad6b>
- rubyPackages_3_0.pango <https://gist.github.com/e45c9d36824abc3c7808be7a1bf5a59f>
- rubyPackages_3_0.ruby-libvirt <https://gist.github.com/f26bdcab397427941a1017d5fff3ad27>
- rubyPackages_3_0.ruby-terminfo <https://gist.github.com/ddcd22e7870e9e5c95cf3e5e48783517>
- rubyPackages_3_0.scrypt <https://gist.github.com/3bf366aeadc962acf255adfba0e1d7d2>

  247 packages built successfully:

- rubyPackages_3_0.CFPropertyList
- rubyPackages_3_0.RubyInline
- rubyPackages_3_0.ZenTest
- rubyPackages_3_0.actioncable
- rubyPackages_3_0.actionmailbox
- rubyPackages_3_0.actionmailer
- rubyPackages_3_0.actionpack
- rubyPackages_3_0.actiontext
- rubyPackages_3_0.actionview
- rubyPackages_3_0.activejob
- rubyPackages_3_0.activemodel
- rubyPackages_3_0.activerecord
- rubyPackages_3_0.activestorage
- rubyPackages_3_0.activesupport
- rubyPackages_3_0.addressable
- rubyPackages_3_0.ast
- rubyPackages_3_0.atk
- rubyPackages_3_0.atomos
- rubyPackages_3_0.awesome_print
- rubyPackages_3_0.bacon
- rubyPackages_3_0.builder
- rubyPackages_3_0.byebug
- rubyPackages_3_0.cairo
- rubyPackages_3_0.cairo-gobject
- rubyPackages_3_0.camping
- rubyPackages_3_0.charlock_holmes
- rubyPackages_3_0.claide
- rubyPackages_3_0.clamp
- rubyPackages_3_0.cld3
- rubyPackages_3_0.cocoapods
- rubyPackages_3_0.cocoapods-acknowledgements
- rubyPackages_3_0.cocoapods-art
- rubyPackages_3_0.cocoapods-browser
- rubyPackages_3_0.cocoapods-clean
- rubyPackages_3_0.cocoapods-clean_build_phases_scripts
- rubyPackages_3_0.cocoapods-core
- rubyPackages_3_0.cocoapods-coverage
- rubyPackages_3_0.cocoapods-deintegrate
- rubyPackages_3_0.cocoapods-dependencies
- rubyPackages_3_0.cocoapods-deploy
- rubyPackages_3_0.cocoapods-disable-podfile-validations
- rubyPackages_3_0.cocoapods-downloader
- rubyPackages_3_0.cocoapods-expert-difficulty
- rubyPackages_3_0.cocoapods-fix-react-native
- rubyPackages_3_0.cocoapods-generate
- rubyPackages_3_0.cocoapods-git_url_rewriter
- rubyPackages_3_0.cocoapods-keys
- rubyPackages_3_0.cocoapods-open
- rubyPackages_3_0.cocoapods-plugins
- rubyPackages_3_0.cocoapods-search
- rubyPackages_3_0.cocoapods-stats
- rubyPackages_3_0.cocoapods-testing
- rubyPackages_3_0.cocoapods-trunk
- rubyPackages_3_0.cocoapods-try
- rubyPackages_3_0.cocoapods-try-release-fix
- rubyPackages_3_0.cocoapods-update-if-you-dare
- rubyPackages_3_0.cocoapods-whitelist
- rubyPackages_3_0.cocoapods-wholemodule
- rubyPackages_3_0.coderay
- rubyPackages_3_0.colorator
- rubyPackages_3_0.colored
- rubyPackages_3_0.colored2
- rubyPackages_3_0.concurrent-ruby
- rubyPackages_3_0.crass
- rubyPackages_3_0.curb
- rubyPackages_3_0.curses
- rubyPackages_3_0.daemons
- rubyPackages_3_0.data_objects
- rubyPackages_3_0.dep-selector-libgecode
- rubyPackages_3_0.diff-lcs
- rubyPackages_3_0.digest-sha3
- rubyPackages_3_0.do_sqlite3
- rubyPackages_3_0.docile
- rubyPackages_3_0.domain_name
- rubyPackages_3_0.dotenv
- rubyPackages_3_0.em-websocket
- rubyPackages_3_0.erubi
- rubyPackages_3_0.escape
- rubyPackages_3_0.ethon
- rubyPackages_3_0.eventmachine
- rubyPackages_3_0.excon
- rubyPackages_3_0.faraday
- rubyPackages_3_0.faraday-net_http
- rubyPackages_3_0.ffi
- rubyPackages_3_0.ffi-compiler
- rubyPackages_3_0.ffi-rzmq-core
- rubyPackages_3_0.fog-core
- rubyPackages_3_0.fog-dnsimple
- rubyPackages_3_0.fog-json
- rubyPackages_3_0.formatador
- rubyPackages_3_0.forwardable-extended
- rubyPackages_3_0.fourflusher
- rubyPackages_3_0.fuzzy_match
- rubyPackages_3_0.gdk_pixbuf2
- rubyPackages_3_0.gio2
- rubyPackages_3_0.gitlab-markup
- rubyPackages_3_0.glib2
- rubyPackages_3_0.globalid
- rubyPackages_3_0.gobject-introspection
- rubyPackages_3_0.gpgme
- rubyPackages_3_0.hashie
- rubyPackages_3_0.highline
- rubyPackages_3_0.hike
- rubyPackages_3_0.hitimes
- rubyPackages_3_0.hpricot
- rubyPackages_3_0.http-accept
- rubyPackages_3_0.http-cookie
- rubyPackages_3_0.httpclient
- rubyPackages_3_0.i18n
- rubyPackages_3_0.iconv
- rubyPackages_3_0.idn-ruby
- rubyPackages_3_0.jbuilder
- rubyPackages_3_0.jekyll
- rubyPackages_3_0.jekyll-sass-converter
- rubyPackages_3_0.jekyll-watch
- rubyPackages_3_0.jmespath
- rubyPackages_3_0.json
- rubyPackages_3_0.jwt
- rubyPackages_3_0.kramdown
- rubyPackages_3_0.kramdown-parser-gfm
- rubyPackages_3_0.libv8
- rubyPackages_3_0.libxml-ruby
- rubyPackages_3_0.liquid
- rubyPackages_3_0.listen
- rubyPackages_3_0.loofah
- rubyPackages_3_0.mab
- rubyPackages_3_0.magic
- rubyPackages_3_0.mail
- rubyPackages_3_0.marcel
- rubyPackages_3_0.markaby
- rubyPackages_3_0.mercenary
- rubyPackages_3_0.method_source
- rubyPackages_3_0.mime-types
- rubyPackages_3_0.mime-types-data
- rubyPackages_3_0.mimemagic
- rubyPackages_3_0.mini_magick
- rubyPackages_3_0.mini_mime
- rubyPackages_3_0.mini_portile2
- rubyPackages_3_0.minitest
- rubyPackages_3_0.molinillo
- rubyPackages_3_0.msgpack
- rubyPackages_3_0.multi_json
- rubyPackages_3_0.multipart-post
- rubyPackages_3_0.mustermann
- rubyPackages_3_0.mysql2
- rubyPackages_3_0.nanaimo
- rubyPackages_3_0.nap
- rubyPackages_3_0.native-package-installer
- rubyPackages_3_0.ncursesw
- rubyPackages_3_0.net-scp
- rubyPackages_3_0.net-ssh
- rubyPackages_3_0.netrc
- rubyPackages_3_0.nio4r
- rubyPackages_3_0.nokogiri
- rubyPackages_3_0.opus-ruby
- rubyPackages_3_0.osx_keychain
- rubyPackages_3_0.ovirt-engine-sdk
- rubyPackages_3_0.parallel
- rubyPackages_3_0.parser
- rubyPackages_3_0.pathutil
- rubyPackages_3_0.patron
- rubyPackages_3_0.pcaprub
- rubyPackages_3_0.pg
- rubyPackages_3_0.pkg-config
- rubyPackages_3_0.polyglot
- rubyPackages_3_0.pry
- rubyPackages_3_0.pry-byebug
- rubyPackages_3_0.pry-doc
- rubyPackages_3_0.public_suffix
- rubyPackages_3_0.puma
- rubyPackages_3_0.racc
- rubyPackages_3_0.rack
- rubyPackages_3_0.rack-protection
- rubyPackages_3_0.rack-test
- rubyPackages_3_0.rails
- rubyPackages_3_0.rails-dom-testing
- rubyPackages_3_0.rails-html-sanitizer
- rubyPackages_3_0.railties
- rubyPackages_3_0.rainbow
- rubyPackages_3_0.rake
- rubyPackages_3_0.rb-fsevent
- rubyPackages_3_0.rb-inotify
- rubyPackages_3_0.rb-readline
- rubyPackages_3_0.rbnacl
- rubyPackages_3_0.re2
- rubyPackages_3_0.redcarpet
- rubyPackages_3_0.redis
- rubyPackages_3_0.redis-rack
- rubyPackages_3_0.redis-store
- rubyPackages_3_0.regexp_parser
- rubyPackages_3_0.rest-client
- rubyPackages_3_0.rexml
- rubyPackages_3_0.rmagick
- rubyPackages_3_0.rouge
- rubyPackages_3_0.rpam2
- rubyPackages_3_0.rspec
- rubyPackages_3_0.rspec-core
- rubyPackages_3_0.rspec-expectations
- rubyPackages_3_0.rspec-mocks
- rubyPackages_3_0.rspec-support
- rubyPackages_3_0.rubocop
- rubyPackages_3_0.rubocop-ast
- rubyPackages_3_0.rubocop-performance
- rubyPackages_3_0.ruby-graphviz
- rubyPackages_3_0.ruby-lxc
- rubyPackages_3_0.ruby-progressbar
- rubyPackages_3_0.ruby-vips
- rubyPackages_3_0.ruby2_keywords
- rubyPackages_3_0.rubyzip
- rubyPackages_3_0.rugged
- rubyPackages_3_0.safe_yaml
- rubyPackages_3_0.sassc
- rubyPackages_3_0.semian
- rubyPackages_3_0.sequel
- rubyPackages_3_0.sequel_pg
- rubyPackages_3_0.simplecov
- rubyPackages_3_0.simplecov-html
- rubyPackages_3_0.simplecov_json_formatter
- rubyPackages_3_0.sinatra
- rubyPackages_3_0.slather
- rubyPackages_3_0.slop
- rubyPackages_3_0.snappy
- rubyPackages_3_0.sprockets
- rubyPackages_3_0.sprockets-rails
- rubyPackages_3_0.sqlite3
- rubyPackages_3_0.taglib-ruby
- rubyPackages_3_0.terminal-table
- rubyPackages_3_0.thor
- rubyPackages_3_0.thrift
- rubyPackages_3_0.tilt
- rubyPackages_3_0.tiny_tds
- rubyPackages_3_0.treetop
- rubyPackages_3_0.typhoeus
- rubyPackages_3_0.tzinfo
- rubyPackages_3_0.unf
- rubyPackages_3_0.unf_ext
- rubyPackages_3_0.unicode-display_width
- rubyPackages_3_0.uuid4r
- rubyPackages_3_0.websocket-driver
- rubyPackages_3_0.websocket-extensions
- rubyPackages_3_0.whois
- rubyPackages_3_0.xcodeproj
- rubyPackages_3_0.xctasks
- rubyPackages_3_0.yard
- rubyPackages_3_0.zeitwerk
- rubyPackages_3_0.zookeeper
- ruby_3_0

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

autoconf is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/interpreters/ruby/default.nix:92:9:
```
   |
92 |         buildInputs = [ autoconf ]
   |         ^
```
- warning: unused-argument

Unused argument: `fetchFromSavannah`.
Near pkgs/development/interpreters/ruby/default.nix:38:31:
```
   |
38 |       , fetchurl, fetchpatch, fetchFromSavannah, fetchFromGitHub
   |                               ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
