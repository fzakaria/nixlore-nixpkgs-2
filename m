From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mips64el support
Date: Mon, 21 Feb 2022 19:41:29 +0000
Message-ID: <161158.c1047180020@nixpkgs.nixlore.dev>
In-Reply-To: <161158@nixpkgs.nixlore.dev>
References: <161158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161158#issuecomment-1047180020
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the blocker PR for all my other mips64 PRs, including #161165 which has been marked as "draft" until this pull is merged.

Reviews would be much appreciated.

~~Also, if anybody has any ideas about this: https://github.com/NixOS/nixpkgs/issues/118481#issuecomment-1047202805 I would sure appreciate hints.  I've been banging my head against the wall on that one.  My original bootstrap started from a really hacky built-using-Debian `nix` binary, and I'm trying to repeat the process without having to do that again.~~ <-- solved by upgrading to nix 2.4.
