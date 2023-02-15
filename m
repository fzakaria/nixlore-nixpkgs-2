From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nix-prefetch-docker: fix cross-platform use
Date: Wed, 15 Feb 2023 17:37:06 +0000
Message-ID: <216188.c1431753326@nixpkgs.nixlore.dev>
In-Reply-To: <216188@nixpkgs.nixlore.dev>
References: <216188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216188#issuecomment-1431753326
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, there was a typo in the tag name. The exact command I used was `nix run nixpkgs#nix-prefetch-docker -- --json pihole/pihole 2023.02.1` but I inadvertently changed the tag name to `2023.02.01` when rewriting the command to the non-`nix run` form.
