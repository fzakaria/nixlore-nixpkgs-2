From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pip: generate and install man pages
Date: Mon, 21 Aug 2023 03:37:41 +0000
Message-ID: <250398.c1685582413@nixpkgs.nixlore.dev>
In-Reply-To: <250398@nixpkgs.nixlore.dev>
References: <250398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250398#issuecomment-1685582413
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fished around for a commit that didn't involve building gcc and found this: https://hydra.nixos.org/jobset/nixpkgs/python-updates/evals. I'll use cdeab96 while staging hasn't been built. (so changes might take a few days more than to arrive depending on what happens with the current staging work)
