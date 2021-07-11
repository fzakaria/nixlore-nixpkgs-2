From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/darwin: update bootstrap tools for x86_64-darwin
Date: Sun, 11 Jul 2021 06:31:40 +0000
Message-ID: <129854.c877749505@nixpkgs.nixlore.dev>
In-Reply-To: <129854@nixpkgs.nixlore.dev>
References: <129854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129854#issuecomment-877749505
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, the whole bootstrapping process is too long for OfBorg. `@thefloweringash` tested much further, though with bootstrap taken from a bit different commit.
> 
> Unless there are any complaints, I'd ask @lovesegfault to upload to tarballs.nixos.org.

Maybe this deserves a Hydra job?

Although being Darwin we might struggle for resources a bit, and I don't have bump-to-front on Hydra to help with that :/
