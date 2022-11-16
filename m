From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipcalc: add patch to disable tests failing in Darwin sandbox
Date: Wed, 16 Nov 2022 10:47:27 +0000
Message-ID: <199120.c1316790936@nixpkgs.nixlore.dev>
In-Reply-To: <199120@nixpkgs.nixlore.dev>
References: <199120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199120#issuecomment-1316790936
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry if I wasn't clear. You don't need to comment out the tests (removing them is fine). It's comments in pkgs/tools/networking/ipcalc/default.nix I was referring to.

Tracking, thank you.

Respun to:

- remove comments from the patchfile
- add an explainer comment in pkgs/tools/networking/ipcalc/default.nix
