From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python: don't use keep for hooks, so they will be spliced
Date: Wed, 26 Jul 2023 20:30:04 +0000
Message-ID: <228139.c1652449905@nixpkgs.nixlore.dev>
In-Reply-To: <228139@nixpkgs.nixlore.dev>
References: <228139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228139#issuecomment-1652449905
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you think we could merge my qutebrowser cross-compilation PRs ahead of this one?  At least that way we could get ofborg to verify that qutebrowser cross-compiles before merging this (or some future version of this) as well as after (i.e. no regressions).

They've been pending since ~April-ish.

Specifically,

- https://github.com/NixOS/nixpkgs/pull/227900
- https://github.com/NixOS/nixpkgs/pull/227902
- https://github.com/NixOS/nixpkgs/pull/227901
- https://github.com/NixOS/nixpkgs/pull/220315
- https://github.com/NixOS/nixpkgs/pull/220319
- https://github.com/NixOS/nixpkgs/pull/220314
- https://github.com/NixOS/nixpkgs/pull/220316
