From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciidoctor: 2.0.10 -> 2.0.12
Date: Wed, 03 Mar 2021 18:11:54 +0000
Message-ID: <114880.c789947006@nixpkgs.nixlore.dev>
In-Reply-To: <114880@nixpkgs.nixlore.dev>
References: <114880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114880#issuecomment-789947006
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 results/asciidoctor/bin/asciidoctor
Traceback (most recent call last):
        9: from results/asciidoctor/bin/asciidoctor:18:in `<main>'
        8: from /nix/store/0si882h9k1wv53k8xs95b7zlg8alj57i-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler.rb:149:in `setup'
        7: from /nix/store/0si882h9k1wv53k8xs95b7zlg8alj57i-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/runtime.rb:20:in `setup'
        6: from /nix/store/0si882h9k1wv53k8xs95b7zlg8alj57i-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/runtime.rb:101:in `block in definition_method'
        5: from /nix/store/0si882h9k1wv53k8xs95b7zlg8alj57i-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/definition.rb:226:in `requested_specs'
        4: from /nix/store/0si882h9k1wv53k8xs95b7zlg8alj57i-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/definition.rb:237:in `specs_for'
        3: from /nix/store/0si882h9k1wv53k8xs95b7zlg8alj57i-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/definition.rb:170:in `specs'
        2: from /nix/store/0si882h9k1wv53k8xs95b7zlg8alj57i-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:80:in `materialize'
        1: from /nix/store/0si882h9k1wv53k8xs95b7zlg8alj57i-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:80:in `map!'
/nix/store/0si882h9k1wv53k8xs95b7zlg8alj57i-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:86:in `block in materialize': Could not find racc-1.5.2 in any of the sources (Bundler::GemNotFound)
```
