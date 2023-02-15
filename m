From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php82: 8.2.2 -> 8.2.3, php81: 8.1.15 -> 8.1.16, php80: 8.0.27 -> 8.0.28
Date: Wed, 15 Feb 2023 20:00:28 +0000
Message-ID: <216348.r1300263877@nixpkgs.nixlore.dev>
In-Reply-To: <216348@nixpkgs.nixlore.dev>
References: <216348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216348#pullrequestreview-1300263877
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I get the following error when trying to build:

```
error: hash mismatch in fixed-output derivation '/nix/store/zyl3gi5rvydz7rbd5499ll369qbgwndc-php-8.1.16.tar.bz2.drv':
         specified: sha256-lfLk8lApBqwjMheESAYBjoiBNfBxhkn0oKZ+QORQ/6E=
            got:    sha256-zZ8OoU2C2UVVh6SaC2yAKnuNj/eXA/n0ixfbAQ+2M84=
```
