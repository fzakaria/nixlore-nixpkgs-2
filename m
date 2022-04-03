From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [haskell-updates] ghc: Backport compact unwind support
Date: Sun, 03 Apr 2022 22:40:11 +0000
Message-ID: <166571.c1086964132@nixpkgs.nixlore.dev>
In-Reply-To: <166571@nixpkgs.nixlore.dev>
References: <166571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166571#issuecomment-1086964132
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Did you check that `ghcHEAD` is new enough to support the flag? If not we should probably take the opportunity to update it to current upstream HEAD.
