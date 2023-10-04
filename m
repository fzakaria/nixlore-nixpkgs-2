From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add per-user groups by default
Date: Wed, 04 Oct 2023 19:31:21 +0000
Message-ID: <199705.c1747511969@nixpkgs.nixlore.dev>
In-Reply-To: <199705@nixpkgs.nixlore.dev>
References: <199705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199705#issuecomment-1747511969
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unless the `users` group is retained, this PR should adjust this Line in the hardened Profile:
> 
> https://github.com/NixOS/nixpkgs/blob/fc66242d50cf5a4cc221b0a9a7bb4e03242ef58c/nixos/modules/profiles/hardened.nix#L20

Fixed in the latest commit (6c90c4077a4d9340d7cb2da6655790efb3b42c37) -- will squash that fixup later.
