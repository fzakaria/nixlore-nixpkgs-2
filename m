From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: install git LFS with --local
Date: Sun, 15 Aug 2021 07:38:35 +0000
Message-ID: <113580.c899009897@nixpkgs.nixlore.dev>
In-Reply-To: <113580@nixpkgs.nixlore.dev>
References: <113580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113580#issuecomment-899009897
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I haven't had time to test this wrt. git submodules, but I created this PR (https://github.com/NixOS/nixpkgs/pull/134122) now to at least make `nix-prefetch-git --fetch-lfs` work out of the box.
