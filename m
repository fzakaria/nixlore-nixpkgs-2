From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: build pbkdf2-sha512 binary in its own derivation
Date: Wed, 08 Feb 2023 10:03:12 +0000
Message-ID: <215243.c1422337442@nixpkgs.nixlore.dev>
In-Reply-To: <215243@nixpkgs.nixlore.dev>
References: <215243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215243#issuecomment-1422337442
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (I do believe that at some point, we should revisit this binary -- perhaps
> rewriting it -- as Clang even just on its default settings emits more
> warnings than you'd want to see in a security-related codebase when
> compiling it.)

That sounds like rewrite it in rust 🚀
