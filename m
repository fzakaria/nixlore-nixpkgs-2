From: "dev-null-undefined" <dev-null-undefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: update.py version update
Date: Wed, 30 Mar 2022 03:18:23 +0000
Message-ID: <166347.c1082578661@nixpkgs.nixlore.dev>
In-Reply-To: <166347@nixpkgs.nixlore.dev>
References: <166347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166347#issuecomment-1082578661
X-GitHub-Login: dev-null-undefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `jetbrains.clion` does not build for me on [553b2f0](https://github.com/NixOS/nixpkgs/commit/553b2f048a98c8432d04dfa38bb3e295d1b1c504):
> 
> ```
> /nix/store/lkk0hf9h4x85mb4lrsf2sh25qm2i4n18-stdenv-linux/setup: line 87: cd: /nix/store/k7xlbwn1sq4is45spnpydc3waq1mphf7-clion-2021.3.4/clion-2021.3.4: No such file or directory
> ```
> 
> I think #166320 is probably still needed.

Well, now I am confused. What is causing this issue? It works for me. There is no difference in the archive. I have no idea what is happening.
