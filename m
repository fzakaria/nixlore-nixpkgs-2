From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-derivation.nix: allow equality-test of meta-check-failing derivations
Date: Sat, 28 Jan 2023 12:43:55 +0000
Message-ID: <213096.c1407391292@nixpkgs.nixlore.dev>
In-Reply-To: <213096@nixpkgs.nixlore.dev>
References: <213096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213096#issuecomment-1407391292
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wow!

Yeah, that was too good to be true.  Disabling the meta checks entirely [gives about the same improvement](https://github.com/NixOS/nixpkgs/pull/213146/checks?check_run_id=10947411947).  I thought it was much worse.

I need to take a closer look at this.
