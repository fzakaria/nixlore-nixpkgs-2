From: "marksisson" <marksisson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.x86_64-darwin.hello fails with infinite recursion at stdenv/generic/make-derivation.nix
Date: Mon, 13 Jun 2022 17:18:27 +0000
Message-ID: <165804.c1154181251@nixpkgs.nixlore.dev>
In-Reply-To: <165804@nixpkgs.nixlore.dev>
References: <165804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165804#issuecomment-1154181251
X-GitHub-Login: marksisson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a Darwin build machine, the same error occurs when trying pkgsCross.iphone64-simulator.hello

see also, #177557
