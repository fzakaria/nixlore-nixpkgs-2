From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gccCrossStageStatic: enable dynamic libraries, rename it
Date: Thu, 29 Jun 2023 20:19:07 +0000
Message-ID: <238154.c1613759604@nixpkgs.nixlore.dev>
In-Reply-To: <238154@nixpkgs.nixlore.dev>
References: <238154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238154#issuecomment-1613759604
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At latest push 9059d97ffddf306b65697a7ff95d697ade9a0c0a, `nix-instantiate . -A pkgsStatic.busyBox` gives the same derivation before and after this PR.

I'll undraftify in the morning once my rebuilds have finished.
