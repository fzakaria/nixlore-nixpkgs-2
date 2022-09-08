From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gsasl: 1.10.0 -> 2.0.1
Date: Thu, 08 Sep 2022 12:13:55 +0000
Message-ID: <186893.c1240635205@nixpkgs.nixlore.dev>
In-Reply-To: <186893@nixpkgs.nixlore.dev>
References: <186893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186893#issuecomment-1240635205
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 186893` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

15 packages built:

- automysqlbackup
- curlFull
- dico
- gobby
- gsasl
- gsignondPlugins.sasl
- haskellPackages.gsasl
- libinfinity
- libjreen
- mailutils
- mpop
- msmtp
- pokerth
- pokerth-server
- vmime

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

dico:

warning: EvalError
Cannot evaluate attribute ‘dico’ in ‘/nix/store/a6pkvxssrph09ih0xkaxrwmx9mxllm62-nixpkgs’.

gobby:

warning: EvalError
Cannot evaluate attribute ‘gobby’ in ‘/nix/store/a6pkvxssrph09ih0xkaxrwmx9mxllm62-nixpkgs’.

gsasl:

warning: EvalError
Cannot evaluate attribute ‘gsasl’ in ‘/nix/store/a6pkvxssrph09ih0xkaxrwmx9mxllm62-nixpkgs’.

gsignondPlugins.sasl:

warning: EvalError
Cannot evaluate attribute ‘gsignondPlugins.sasl’ in ‘/nix/store/a6pkvxssrph09ih0xkaxrwmx9mxllm62-nixpkgs’.

haskellPackages.gsasl:

warning: EvalError
Cannot evaluate attribute ‘haskellPackages.gsasl’ in ‘/nix/store/a6pkvxssrph09ih0xkaxrwmx9mxllm62-nixpkgs’.

libinfinity:

warning: EvalError
Cannot evaluate attribute ‘libinfinity’ in ‘/nix/store/a6pkvxssrph09ih0xkaxrwmx9mxllm62-nixpkgs’.

libjreen:

warning: EvalError
Cannot evaluate attribute ‘libjreen’ in ‘/nix/store/a6pkvxssrph09ih0xkaxrwmx9mxllm62-nixpkgs’.

mailutils:

warning: EvalError
Cannot evaluate attribute ‘mailutils’ in ‘/nix/store/a6pkvxssrph09ih0xkaxrwmx9mxllm62-nixpkgs’.

mpop:

warning: EvalError
Cannot evaluate attribute ‘mpop’ in ‘/nix/store/a6pkvxssrph09ih0xkaxrwmx9mxllm62-nixpkgs’.

pokerth:

warning: EvalError
Cannot evaluate attribute ‘pokerth’ in ‘/nix/store/a6pkvxssrph09ih0xkaxrwmx9mxllm62-nixpkgs’.

pokerth-server:

warning: EvalError
Cannot evaluate attribute ‘pokerth-server’ in ‘/nix/store/a6pkvxssrph09ih0xkaxrwmx9mxllm62-nixpkgs’.

vmime:

warning: EvalError
Cannot evaluate attribute ‘vmime’ in ‘/nix/store/a6pkvxssrph09ih0xkaxrwmx9mxllm62-nixpkgs’.
