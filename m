From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-wide: rename nixos-rebuild to nixos-config
Date: Mon, 28 Jun 2021 15:03:59 +0000
Message-ID: <100578.c869761748@nixpkgs.nixlore.dev>
In-Reply-To: <100578@nixpkgs.nixlore.dev>
References: <100578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100578#issuecomment-869761748
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm do you have capacity to tackle this anytime soon? Otherwise I'm happy to follow up with an up to date PR.

I think both `nixos-config` and `nixos` would be improvements. In the interest of keeping this separate from the Platonic ideal of a `nixos` top-level command though, I think I'd rather stay conservative/incremental and go with `nixos-config`. We can aim higher next time.
