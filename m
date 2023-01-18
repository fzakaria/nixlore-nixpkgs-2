From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Wed, 18 Jan 2023 22:47:23 +0000
Message-ID: <209870.c1396196425@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1396196425
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest push fixes `crosvm`.  ~Firefox is still building; if it finishes then~ I ~will~ have rebuilt my entire system atop this PR and ~can start~ am running it.

Edit 2023-Jan-19: rebuilt and rebooted :rocket: on `x86_64` and `powerpc64le` at 409783de53c6f27a572510b7ab37a708c533d44d.  Arm will take a few more days as usual.
