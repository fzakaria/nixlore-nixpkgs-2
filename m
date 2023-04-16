From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: fix libgcc_s.so.1 -> not found
Date: Sun, 16 Apr 2023 22:34:53 +0000
Message-ID: <226489.r1387078299@nixpkgs.nixlore.dev>
In-Reply-To: <226489@nixpkgs.nixlore.dev>
References: <226489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226489#pullrequestreview-1387078299
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good but most of this belongs in a separate PR.

If you can split that out and provide the `nix build` expression that reproduces the bug I will merge this.
