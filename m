From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: install git LFS with --local
Date: Wed, 04 Aug 2021 09:12:39 +0000
Message-ID: <113580.r722049465@nixpkgs.nixlore.dev>
In-Reply-To: <113580@nixpkgs.nixlore.dev>
References: <113580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113580#pullrequestreview-722049465
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is much better than the current situation: I'm having problems using `nix-prefetch-git --fetch-lfs` at all (on current master). I think we should (rebase and) merge.

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
