From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numix-cursor-theme: patch inkscape command
Date: Thu, 29 Oct 2020 09:29:55 +0000
Message-ID: <102007.c718542956@nixpkgs.nixlore.dev>
In-Reply-To: <102007@nixpkgs.nixlore.dev>
References: <102007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102007#issuecomment-718542956
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102007` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- numix-cursor-theme
```
hash mismatch in fixed-output derivation '/nix/store/1wbjd2lglw8c8van7sbkzplixfdf077m-support-inkscape-1-in-numix-cursor-theme.patch':
  wanted: sha256:1cv6sj7jaf459p195x2brjwyim1j61586jywvgw4y3m37yv3ipa2
  got:    sha256:174kmhlvv76wwvndkys78aqc32051sqg3wzc0xg6b7by4agrbg76
```
