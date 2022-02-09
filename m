From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chef-dk: install all binaries
Date: Wed, 09 Feb 2022 19:08:36 +0000
Message-ID: <158813.r877934573@nixpkgs.nixlore.dev>
In-Reply-To: <158813@nixpkgs.nixlore.dev>
References: <158813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158813#pullrequestreview-877934573
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 158813` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- chefdk

---
```session
$ ls /nix/store/hbmazbqhh0gm4gwfqygain0wvf8s5ph3-chef-dk-4.13.3/bin
berks    chef        chef-zero  erubis          foodcritic    httpclient  ldiff           ohai   pry     rake     ruby-parse    rwinrmcp  tt
bundle   chef-cli    coderay    fauxhai         generate-api  kitchen     mixlib-install  pirb   racc    rspec    ruby-rewrite  setup
bundler  chef-vault  console    ffi-yajl-bench  htmldiff      knife       nokogiri        pruby  rackup  rubocop  rwinrm        thor
```
