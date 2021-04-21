From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages: update
Date: Wed, 21 Apr 2021 06:44:06 +0000
Message-ID: <120025.c823819147@nixpkgs.nixlore.dev>
In-Reply-To: <120025@nixpkgs.nixlore.dev>
References: <120025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120025#issuecomment-823819147
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120025` at b94923b0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- rubyPackages_3_0.scrypt <https://gist.github.com/d0f73ef39fb2054885d62124f805d4e5>

  374 packages built successfully:

- rubyPackages.actioncable (rubyPackages_2_6.actioncable)
- rubyPackages.actionmailbox (rubyPackages_2_6.actionmailbox)
- rubyPackages.actionmailer (rubyPackages_2_6.actionmailer)
- rubyPackages.actionpack (rubyPackages_2_6.actionpack)
- rubyPackages.actiontext (rubyPackages_2_6.actiontext)
- rubyPackages.actionview (rubyPackages_2_6.actionview)
- rubyPackages.activejob (rubyPackages_2_6.activejob)
- rubyPackages.activemodel (rubyPackages_2_6.activemodel)
- rubyPackages.activerecord (rubyPackages_2_6.activerecord)
- rubyPackages.activestorage (rubyPackages_2_6.activestorage)
- rubyPackages.activesupport (rubyPackages_2_6.activesupport)
- rubyPackages.ast (rubyPackages_2_6.ast)
- rubyPackages.atk (rubyPackages_2_6.atk)
- rubyPackages.awesome_print (rubyPackages_2_6.awesome_print)
- rubyPackages.cairo (rubyPackages_2_6.cairo)
- rubyPackages.cairo-gobject (rubyPackages_2_6.cairo-gobject)
- rubyPackages.cld3 (rubyPackages_2_6.cld3)
- rubyPackages.cocoapods (rubyPackages_2_6.cocoapods)
- rubyPackages.cocoapods-acknowledgements (rubyPackages_2_6.cocoapods-acknowledgements)
- rubyPackages.cocoapods-browser (rubyPackages_2_6.cocoapods-browser)
- rubyPackages.cocoapods-clean_build_phases_scripts (rubyPackages_2_6.cocoapods-clean_build_phases_scripts)
- rubyPackages.cocoapods-core (rubyPackages_2_6.cocoapods-core)
- rubyPackages.cocoapods-coverage (rubyPackages_2_6.cocoapods-coverage)
- rubyPackages.cocoapods-dependencies (rubyPackages_2_6.cocoapods-dependencies)
- rubyPackages.cocoapods-deploy (rubyPackages_2_6.cocoapods-deploy)
- rubyPackages.cocoapods-disable-podfile-validations (rubyPackages_2_6.cocoapods-disable-podfile-validations)
- rubyPackages.cocoapods-generate (rubyPackages_2_6.cocoapods-generate)
- rubyPackages.cocoapods-git_url_rewriter (rubyPackages_2_6.cocoapods-git_url_rewriter)
- rubyPackages.cocoapods-keys (rubyPackages_2_6.cocoapods-keys)
- rubyPackages.cocoapods-open (rubyPackages_2_6.cocoapods-open)
- rubyPackages.cocoapods-testing (rubyPackages_2_6.cocoapods-testing)
- rubyPackages.cocoapods-try-release-fix (rubyPackages_2_6.cocoapods-try-release-fix)
- rubyPackages.cocoapods-whitelist (rubyPackages_2_6.cocoapods-whitelist)
- rubyPackages.concurrent-ruby (rubyPackages_2_6.concurrent-ruby)
- rubyPackages.docile (rubyPackages_2_6.docile)
- rubyPackages.ethon (rubyPackages_2_6.ethon)
- rubyPackages.excon (rubyPackages_2_6.excon)
- rubyPackages.faraday (rubyPackages_2_6.faraday)
- rubyPackages.faraday-excon (rubyPackages_2_6.faraday-excon)
- rubyPackages.faraday-net_http (rubyPackages_2_6.faraday-net_http)
- rubyPackages.faraday-net_http_persistent (rubyPackages_2_6.faraday-net_http_persistent)
- rubyPackages.ffi (rubyPackages_2_6.ffi)
- rubyPackages.ffi-compiler (rubyPackages_2_6.ffi-compiler)
- rubyPackages.ffi-rzmq-core (rubyPackages_2_6.ffi-rzmq-core)
- rubyPackages.fog-core (rubyPackages_2_6.fog-core)
- rubyPackages.fog-dnsimple (rubyPackages_2_6.fog-dnsimple)
- rubyPackages.fog-json (rubyPackages_2_6.fog-json)
- rubyPackages.gdk_pixbuf2 (rubyPackages_2_6.gdk_pixbuf2)
- rubyPackages.gio2 (rubyPackages_2_6.gio2)
- rubyPackages.glib2 (rubyPackages_2_6.glib2)
- rubyPackages.globalid (rubyPackages_2_6.globalid)
- rubyPackages.gobject-introspection (rubyPackages_2_6.gobject-introspection)
- rubyPackages.gtk2 (rubyPackages_2_6.gtk2)
- rubyPackages.i18n (rubyPackages_2_6.i18n)
- rubyPackages.jbuilder (rubyPackages_2_6.jbuilder)
- rubyPackages.jekyll (rubyPackages_2_6.jekyll)
- rubyPackages.jekyll-sass-converter (rubyPackages_2_6.jekyll-sass-converter)
- rubyPackages.jekyll-watch (rubyPackages_2_6.jekyll-watch)
- rubyPackages.jwt (rubyPackages_2_6.jwt)
- rubyPackages.kramdown (rubyPackages_2_6.kramdown)
- rubyPackages.kramdown-parser-gfm (rubyPackages_2_6.kramdown-parser-gfm)
- rubyPackages.kramdown-rfc2629 (rubyPackages_2_6.kramdown-rfc2629)
- rubyPackages.listen (rubyPackages_2_6.listen)
- rubyPackages.loofah (rubyPackages_2_6.loofah)
- rubyPackages.magic (rubyPackages_2_6.magic)
- rubyPackages.mail (rubyPackages_2_6.mail)
- rubyPackages.marcel (rubyPackages_2_6.marcel)
- rubyPackages.mime-types (rubyPackages_2_6.mime-types)
- rubyPackages.mime-types-data (rubyPackages_2_6.mime-types-data)
- rubyPackages.mini_mime (rubyPackages_2_6.mini_mime)
- rubyPackages.minitest (rubyPackages_2_6.minitest)
- rubyPackages.msgpack (rubyPackages_2_6.msgpack)
- rubyPackages.mustermann (rubyPackages_2_6.mustermann)
- rubyPackages.native-package-installer (rubyPackages_2_6.native-package-installer)
- rubyPackages.nio4r (rubyPackages_2_6.nio4r)
- rubyPackages.nokogiri (rubyPackages_2_6.nokogiri)
- rubyPackages.opus-ruby (rubyPackages_2_6.opus-ruby)
- rubyPackages.ovirt-engine-sdk (rubyPackages_2_6.ovirt-engine-sdk)
- rubyPackages.pango (rubyPackages_2_6.pango)
- rubyPackages.parser (rubyPackages_2_6.parser)
- rubyPackages.pkg-config (rubyPackages_2_6.pkg-config)
- rubyPackages.pry (rubyPackages_2_6.pry)
- rubyPackages.pry-byebug (rubyPackages_2_6.pry-byebug)
- rubyPackages.pry-doc (rubyPackages_2_6.pry-doc)
- rubyPackages.puma (rubyPackages_2_6.puma)
- rubyPackages.rails (rubyPackages_2_6.rails)
- rubyPackages.rails-dom-testing (rubyPackages_2_6.rails-dom-testing)
- rubyPackages.rails-html-sanitizer (rubyPackages_2_6.rails-html-sanitizer)
- rubyPackages.railties (rubyPackages_2_6.railties)
- rubyPackages.rb-inotify (rubyPackages_2_6.rb-inotify)
- rubyPackages.rbnacl (rubyPackages_2_6.rbnacl)
- rubyPackages.re2 (rubyPackages_2_6.re2)
- rubyPackages.red-colors (rubyPackages_2_6.red-colors)
- rubyPackages.regexp_parser (rubyPackages_2_6.regexp_parser)
- rubyPackages.rest-client (rubyPackages_2_6.rest-client)
- rubyPackages.rexml (rubyPackages_2_6.rexml)
- rubyPackages.rmagick (rubyPackages_2_6.rmagick)
- rubyPackages.rspec (rubyPackages_2_6.rspec)
- rubyPackages.rspec-core (rubyPackages_2_6.rspec-core)
- rubyPackages.rspec-expectations (rubyPackages_2_6.rspec-expectations)
- rubyPackages.rspec-mocks (rubyPackages_2_6.rspec-mocks)
- rubyPackages.rspec-support (rubyPackages_2_6.rspec-support)
- rubyPackages.rubocop (rubyPackages_2_6.rubocop)
- rubyPackages.rubocop-ast (rubyPackages_2_6.rubocop-ast)
- rubyPackages.rubocop-performance (rubyPackages_2_6.rubocop-performance)
- rubyPackages.ruby-graphviz (rubyPackages_2_6.ruby-graphviz)
- rubyPackages.ruby-vips (rubyPackages_2_6.ruby-vips)
- rubyPackages.ruby2_keywords (rubyPackages_2_6.ruby2_keywords)
- rubyPackages.sassc (rubyPackages_2_6.sassc)
- rubyPackages.scrypt (rubyPackages_2_6.scrypt)
- rubyPackages.semian (rubyPackages_2_6.semian)
- rubyPackages.sequel (rubyPackages_2_6.sequel)
- rubyPackages.sequel_pg (rubyPackages_2_6.sequel_pg)
- rubyPackages.simplecov (rubyPackages_2_6.simplecov)
- rubyPackages.sinatra (rubyPackages_2_6.sinatra)
- rubyPackages.slather (rubyPackages_2_6.slather)
- rubyPackages.sprockets (rubyPackages_2_6.sprockets)
- rubyPackages.sprockets-rails (rubyPackages_2_6.sprockets-rails)
- rubyPackages.taglib-ruby (rubyPackages_2_6.taglib-ruby)
- rubyPackages.thor (rubyPackages_2_6.thor)
- rubyPackages.thrift (rubyPackages_2_6.thrift)
- rubyPackages.typhoeus (rubyPackages_2_6.typhoeus)
- rubyPackages.tzinfo (rubyPackages_2_6.tzinfo)
- rubyPackages.whois (rubyPackages_2_6.whois)
- rubyPackages.xctasks (rubyPackages_2_6.xctasks)
- rubyPackages_2_7.actioncable
- rubyPackages_2_7.actionmailbox
- rubyPackages_2_7.actionmailer
- rubyPackages_2_7.actionpack
- rubyPackages_2_7.actiontext
- rubyPackages_2_7.actionview
- rubyPackages_2_7.activejob
- rubyPackages_2_7.activemodel
- rubyPackages_2_7.activerecord
- rubyPackages_2_7.activestorage
- rubyPackages_2_7.activesupport
- rubyPackages_2_7.ast
- rubyPackages_2_7.atk
- rubyPackages_2_7.awesome_print
- rubyPackages_2_7.cairo
- rubyPackages_2_7.cairo-gobject
- rubyPackages_2_7.cld3
- rubyPackages_2_7.cocoapods
- rubyPackages_2_7.cocoapods-acknowledgements
- rubyPackages_2_7.cocoapods-browser
- rubyPackages_2_7.cocoapods-clean_build_phases_scripts
- rubyPackages_2_7.cocoapods-core
- rubyPackages_2_7.cocoapods-coverage
- rubyPackages_2_7.cocoapods-dependencies
- rubyPackages_2_7.cocoapods-deploy
- rubyPackages_2_7.cocoapods-disable-podfile-validations
- rubyPackages_2_7.cocoapods-generate
- rubyPackages_2_7.cocoapods-git_url_rewriter
- rubyPackages_2_7.cocoapods-keys
- rubyPackages_2_7.cocoapods-open
- rubyPackages_2_7.cocoapods-testing
- rubyPackages_2_7.cocoapods-try-release-fix
- rubyPackages_2_7.cocoapods-whitelist
- rubyPackages_2_7.concurrent-ruby
- rubyPackages_2_7.docile
- rubyPackages_2_7.ethon
- rubyPackages_2_7.excon
- rubyPackages_2_7.faraday
- rubyPackages_2_7.faraday-excon
- rubyPackages_2_7.faraday-net_http
- rubyPackages_2_7.faraday-net_http_persistent
- rubyPackages_2_7.ffi
- rubyPackages_2_7.ffi-compiler
- rubyPackages_2_7.ffi-rzmq-core
- rubyPackages_2_7.fog-core
- rubyPackages_2_7.fog-dnsimple
- rubyPackages_2_7.fog-json
- rubyPackages_2_7.gdk_pixbuf2
- rubyPackages_2_7.gio2
- rubyPackages_2_7.glib2
- rubyPackages_2_7.globalid
- rubyPackages_2_7.gobject-introspection
- rubyPackages_2_7.gtk2
- rubyPackages_2_7.i18n
- rubyPackages_2_7.jbuilder
- rubyPackages_2_7.jekyll
- rubyPackages_2_7.jekyll-sass-converter
- rubyPackages_2_7.jekyll-watch
- rubyPackages_2_7.jwt
- rubyPackages_2_7.kramdown
- rubyPackages_2_7.kramdown-parser-gfm
- rubyPackages_2_7.kramdown-rfc2629
- rubyPackages_2_7.listen
- rubyPackages_2_7.loofah
- rubyPackages_2_7.magic
- rubyPackages_2_7.mail
- rubyPackages_2_7.marcel
- rubyPackages_2_7.mime-types
- rubyPackages_2_7.mime-types-data
- rubyPackages_2_7.mini_mime
- rubyPackages_2_7.minitest
- rubyPackages_2_7.msgpack
- rubyPackages_2_7.mustermann
- rubyPackages_2_7.native-package-installer
- rubyPackages_2_7.nio4r
- rubyPackages_2_7.nokogiri
- rubyPackages_2_7.opus-ruby
- rubyPackages_2_7.ovirt-engine-sdk
- rubyPackages_2_7.pango
- rubyPackages_2_7.parser
- rubyPackages_2_7.pkg-config
- rubyPackages_2_7.pry
- rubyPackages_2_7.pry-byebug
- rubyPackages_2_7.pry-doc
- rubyPackages_2_7.puma
- rubyPackages_2_7.rails
- rubyPackages_2_7.rails-dom-testing
- rubyPackages_2_7.rails-html-sanitizer
- rubyPackages_2_7.railties
- rubyPackages_2_7.rb-inotify
- rubyPackages_2_7.rbnacl
- rubyPackages_2_7.re2
- rubyPackages_2_7.red-colors
- rubyPackages_2_7.regexp_parser
- rubyPackages_2_7.rest-client
- rubyPackages_2_7.rexml
- rubyPackages_2_7.rmagick
- rubyPackages_2_7.rspec
- rubyPackages_2_7.rspec-core
- rubyPackages_2_7.rspec-expectations
- rubyPackages_2_7.rspec-mocks
- rubyPackages_2_7.rspec-support
- rubyPackages_2_7.rubocop
- rubyPackages_2_7.rubocop-ast
- rubyPackages_2_7.rubocop-performance
- rubyPackages_2_7.ruby-graphviz
- rubyPackages_2_7.ruby-vips
- rubyPackages_2_7.ruby2_keywords
- rubyPackages_2_7.sassc
- rubyPackages_2_7.scrypt
- rubyPackages_2_7.semian
- rubyPackages_2_7.sequel
- rubyPackages_2_7.sequel_pg
- rubyPackages_2_7.simplecov
- rubyPackages_2_7.sinatra
- rubyPackages_2_7.slather
- rubyPackages_2_7.sprockets
- rubyPackages_2_7.sprockets-rails
- rubyPackages_2_7.taglib-ruby
- rubyPackages_2_7.thor
- rubyPackages_2_7.thrift
- rubyPackages_2_7.typhoeus
- rubyPackages_2_7.tzinfo
- rubyPackages_2_7.whois
- rubyPackages_2_7.xctasks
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
- rubyPackages_3_0.ast
- rubyPackages_3_0.atk
- rubyPackages_3_0.awesome_print
- rubyPackages_3_0.cairo
- rubyPackages_3_0.cairo-gobject
- rubyPackages_3_0.cld3
- rubyPackages_3_0.cocoapods
- rubyPackages_3_0.cocoapods-acknowledgements
- rubyPackages_3_0.cocoapods-browser
- rubyPackages_3_0.cocoapods-clean_build_phases_scripts
- rubyPackages_3_0.cocoapods-core
- rubyPackages_3_0.cocoapods-coverage
- rubyPackages_3_0.cocoapods-dependencies
- rubyPackages_3_0.cocoapods-deploy
- rubyPackages_3_0.cocoapods-disable-podfile-validations
- rubyPackages_3_0.cocoapods-generate
- rubyPackages_3_0.cocoapods-git_url_rewriter
- rubyPackages_3_0.cocoapods-keys
- rubyPackages_3_0.cocoapods-open
- rubyPackages_3_0.cocoapods-testing
- rubyPackages_3_0.cocoapods-try-release-fix
- rubyPackages_3_0.cocoapods-whitelist
- rubyPackages_3_0.concurrent-ruby
- rubyPackages_3_0.docile
- rubyPackages_3_0.ethon
- rubyPackages_3_0.excon
- rubyPackages_3_0.faraday
- rubyPackages_3_0.faraday-excon
- rubyPackages_3_0.faraday-net_http
- rubyPackages_3_0.faraday-net_http_persistent
- rubyPackages_3_0.ffi
- rubyPackages_3_0.ffi-compiler
- rubyPackages_3_0.ffi-rzmq-core
- rubyPackages_3_0.fog-core
- rubyPackages_3_0.fog-dnsimple
- rubyPackages_3_0.fog-json
- rubyPackages_3_0.gdk_pixbuf2
- rubyPackages_3_0.gio2
- rubyPackages_3_0.glib2
- rubyPackages_3_0.globalid
- rubyPackages_3_0.gobject-introspection
- rubyPackages_3_0.gtk2
- rubyPackages_3_0.i18n
- rubyPackages_3_0.jbuilder
- rubyPackages_3_0.jekyll
- rubyPackages_3_0.jekyll-sass-converter
- rubyPackages_3_0.jekyll-watch
- rubyPackages_3_0.jwt
- rubyPackages_3_0.kramdown
- rubyPackages_3_0.kramdown-parser-gfm
- rubyPackages_3_0.kramdown-rfc2629
- rubyPackages_3_0.listen
- rubyPackages_3_0.loofah
- rubyPackages_3_0.magic
- rubyPackages_3_0.mail
- rubyPackages_3_0.marcel
- rubyPackages_3_0.mime-types
- rubyPackages_3_0.mime-types-data
- rubyPackages_3_0.mini_mime
- rubyPackages_3_0.minitest
- rubyPackages_3_0.msgpack
- rubyPackages_3_0.mustermann
- rubyPackages_3_0.native-package-installer
- rubyPackages_3_0.nio4r
- rubyPackages_3_0.nokogiri
- rubyPackages_3_0.opus-ruby
- rubyPackages_3_0.ovirt-engine-sdk
- rubyPackages_3_0.pango
- rubyPackages_3_0.parser
- rubyPackages_3_0.pkg-config
- rubyPackages_3_0.pry
- rubyPackages_3_0.pry-byebug
- rubyPackages_3_0.pry-doc
- rubyPackages_3_0.puma
- rubyPackages_3_0.rails
- rubyPackages_3_0.rails-dom-testing
- rubyPackages_3_0.rails-html-sanitizer
- rubyPackages_3_0.railties
- rubyPackages_3_0.rb-inotify
- rubyPackages_3_0.rbnacl
- rubyPackages_3_0.re2
- rubyPackages_3_0.red-colors
- rubyPackages_3_0.regexp_parser
- rubyPackages_3_0.rest-client
- rubyPackages_3_0.rexml
- rubyPackages_3_0.rmagick
- rubyPackages_3_0.rspec
- rubyPackages_3_0.rspec-core
- rubyPackages_3_0.rspec-expectations
- rubyPackages_3_0.rspec-mocks
- rubyPackages_3_0.rspec-support
- rubyPackages_3_0.rubocop
- rubyPackages_3_0.rubocop-ast
- rubyPackages_3_0.rubocop-performance
- rubyPackages_3_0.ruby-graphviz
- rubyPackages_3_0.ruby-vips
- rubyPackages_3_0.ruby2_keywords
- rubyPackages_3_0.sassc
- rubyPackages_3_0.semian
- rubyPackages_3_0.sequel
- rubyPackages_3_0.sequel_pg
- rubyPackages_3_0.simplecov
- rubyPackages_3_0.sinatra
- rubyPackages_3_0.slather
- rubyPackages_3_0.sprockets
- rubyPackages_3_0.sprockets-rails
- rubyPackages_3_0.taglib-ruby
- rubyPackages_3_0.thor
- rubyPackages_3_0.thrift
- rubyPackages_3_0.typhoeus
- rubyPackages_3_0.tzinfo
- rubyPackages_3_0.whois
- rubyPackages_3_0.xctasks

  2 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'vips_libname = 'vips'' doesn't match anything in file 'lib/vips.rb'
Near pkgs/top-level/ruby-packages.nix:2245:0:
```
     |
2245 |     version = "2.1.0";
     | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'gem_root = spec.gem_dir' doesn't match anything in file 'lib/sassc/native.rb'
Near pkgs/top-level/ruby-packages.nix:2307:0:
```
     |
2307 |     version = "2.4.0";
     | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
