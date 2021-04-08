From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby: 2.6.6 -> 2.6.7, 2.7.2 -> 2.7.3
Date: Thu, 08 Apr 2021 03:40:42 +0000
Message-ID: <118774.c815422414@nixpkgs.nixlore.dev>
In-Reply-To: <118774@nixpkgs.nixlore.dev>
References: <118774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118774#issuecomment-815422414
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118774` at 83612c3f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  470 packages marked as broken and skipped:

- agdaPackages.iowa-stdlib
- aldor
- apostrophe
- aqemu
- atom-beta
- autotrace
- bareos
- bonfire
- cassandra_2_1
- cassandra_2_2
- ...

  5589 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- Fabric (python38Packages.Fabric)
- MIDIVisualizer
- R
- Sylk
- _1password-gui
- _3llo
- abcl
- abiword
- ...

  107 packages built successfully:

- arduino-ci
- brakeman
- bundler
- drake
- git-fame
- h
- maphosts
- matter-compiler
- nix-universal-prefetch
- one_gadget
- overcommit
- papertrail
- pws
- rake
- reckon
- ruby (ruby_2_6)
- ruby-zoom
- rubyPackages.CFPropertyList (rubyPackages_2_6.CFPropertyList)
- rubyPackages.ZenTest (rubyPackages_2_6.ZenTest)
- rubyPackages.actionview (rubyPackages_2_6.actionview)
- rubyPackages.activejob (rubyPackages_2_6.activejob)
- rubyPackages.activemodel (rubyPackages_2_6.activemodel)
- rubyPackages.activesupport (rubyPackages_2_6.activesupport)
- rubyPackages.addressable (rubyPackages_2_6.addressable)
- rubyPackages.ast (rubyPackages_2_6.ast)
- rubyPackages.atomos (rubyPackages_2_6.atomos)
- rubyPackages.builder (rubyPackages_2_6.builder)
- rubyPackages.claide (rubyPackages_2_6.claide)
- rubyPackages.cocoapods (rubyPackages_2_6.cocoapods)
- rubyPackages.cocoapods-core (rubyPackages_2_6.cocoapods-core)
- rubyPackages.cocoapods-deintegrate (rubyPackages_2_6.cocoapods-deintegrate)
- rubyPackages.cocoapods-downloader (rubyPackages_2_6.cocoapods-downloader)
- rubyPackages.cocoapods-plugins (rubyPackages_2_6.cocoapods-plugins)
- rubyPackages.cocoapods-search (rubyPackages_2_6.cocoapods-search)
- rubyPackages.cocoapods-stats (rubyPackages_2_6.cocoapods-stats)
- rubyPackages.cocoapods-trunk (rubyPackages_2_6.cocoapods-trunk)
- rubyPackages.cocoapods-try (rubyPackages_2_6.cocoapods-try)
- rubyPackages.coderay (rubyPackages_2_6.coderay)
- rubyPackages.colored (rubyPackages_2_6.colored)
- rubyPackages.colored2 (rubyPackages_2_6.colored2)
- rubyPackages.concurrent-ruby (rubyPackages_2_6.concurrent-ruby)
- rubyPackages.crass (rubyPackages_2_6.crass)
- rubyPackages.diff-lcs (rubyPackages_2_6.diff-lcs)
- rubyPackages.domain_name (rubyPackages_2_6.domain_name)
- rubyPackages.dotenv (rubyPackages_2_6.dotenv)
- rubyPackages.erubi (rubyPackages_2_6.erubi)
- rubyPackages.escape (rubyPackages_2_6.escape)
- rubyPackages.excon (rubyPackages_2_6.excon)
- rubyPackages.formatador (rubyPackages_2_6.formatador)
- rubyPackages.forwardable-extended (rubyPackages_2_6.forwardable-extended)
- rubyPackages.fourflusher (rubyPackages_2_6.fourflusher)
- rubyPackages.fuzzy_match (rubyPackages_2_6.fuzzy_match)
- rubyPackages.globalid (rubyPackages_2_6.globalid)
- rubyPackages.highline (rubyPackages_2_6.highline)
- rubyPackages.http-cookie (rubyPackages_2_6.http-cookie)
- rubyPackages.i18n (rubyPackages_2_6.i18n)
- rubyPackages.jmespath (rubyPackages_2_6.jmespath)
- rubyPackages.jwt (rubyPackages_2_6.jwt)
- rubyPackages.loofah (rubyPackages_2_6.loofah)
- rubyPackages.marcel (rubyPackages_2_6.marcel)
- rubyPackages.mercenary (rubyPackages_2_6.mercenary)
- rubyPackages.method_source (rubyPackages_2_6.method_source)
- rubyPackages.mime-types (rubyPackages_2_6.mime-types)
- rubyPackages.mime-types-data (rubyPackages_2_6.mime-types-data)
- rubyPackages.mimemagic (rubyPackages_2_6.mimemagic)
- rubyPackages.mini_mime (rubyPackages_2_6.mini_mime)
- rubyPackages.mini_portile2 (rubyPackages_2_6.mini_portile2)
- rubyPackages.minitest (rubyPackages_2_6.minitest)
- rubyPackages.molinillo (rubyPackages_2_6.molinillo)
- rubyPackages.multi_json (rubyPackages_2_6.multi_json)
- rubyPackages.multipart-post (rubyPackages_2_6.multipart-post)
- rubyPackages.nanaimo (rubyPackages_2_6.nanaimo)
- rubyPackages.nap (rubyPackages_2_6.nap)
- rubyPackages.native-package-installer (rubyPackages_2_6.native-package-installer)
- rubyPackages.netrc (rubyPackages_2_6.netrc)
- rubyPackages.nokogiri (rubyPackages_2_6.nokogiri)
- rubyPackages.parallel (rubyPackages_2_6.parallel)
- rubyPackages.pkg-config (rubyPackages_2_6.pkg-config)
- rubyPackages.polyglot (rubyPackages_2_6.polyglot)
- rubyPackages.public_suffix (rubyPackages_2_6.public_suffix)
- rubyPackages.racc (rubyPackages_2_6.racc)
- rubyPackages.rack (rubyPackages_2_6.rack)
- rubyPackages.rack-test (rubyPackages_2_6.rack-test)
- rubyPackages.rails-dom-testing (rubyPackages_2_6.rails-dom-testing)
- rubyPackages.rails-html-sanitizer (rubyPackages_2_6.rails-html-sanitizer)
- rubyPackages.rb-fsevent (rubyPackages_2_6.rb-fsevent)
- rubyPackages.regexp_parser (rubyPackages_2_6.regexp_parser)
- rubyPackages.rexml (rubyPackages_2_6.rexml)
- rubyPackages.rouge (rubyPackages_2_6.rouge)
- rubyPackages.rspec-support (rubyPackages_2_6.rspec-support)
- rubyPackages.ruby-progressbar (rubyPackages_2_6.ruby-progressbar)
- rubyPackages.ruby2_keywords (rubyPackages_2_6.ruby2_keywords)
- rubyPackages.rubyzip (rubyPackages_2_6.rubyzip)
- rubyPackages.safe_yaml (rubyPackages_2_6.safe_yaml)
- rubyPackages.tilt (rubyPackages_2_6.tilt)
- rubyPackages.treetop (rubyPackages_2_6.treetop)
- rubyPackages.tzinfo (rubyPackages_2_6.tzinfo)
- rubyPackages.unf (rubyPackages_2_6.unf)
- rubyPackages.unf_ext (rubyPackages_2_6.unf_ext)
- rubyPackages.unicode-display_width (rubyPackages_2_6.unicode-display_width)
- rubyPackages.websocket-extensions (rubyPackages_2_6.websocket-extensions)
- rubyPackages.xcodeproj (rubyPackages_2_6.xcodeproj)
- rubyPackages.zeitwerk (rubyPackages_2_6.zeitwerk)
- rufo
- sqlint
- tmuxPlugins.jump
- wayback_machine_downloader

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
