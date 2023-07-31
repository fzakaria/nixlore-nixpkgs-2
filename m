From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk2,gtk3: rename derivation name
Date: Mon, 31 Jul 2023 04:44:39 +0000
Message-ID: <246248.c1657568022@nixpkgs.nixlore.dev>
In-Reply-To: <246248@nixpkgs.nixlore.dev>
References: <246248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246248#issuecomment-1657568022
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the issue is someone with `gtk3` installed globally with `nix-env` for `gtk-launch` or similar might get upgraded to `gtk4`? Seems marginal to me (and I believe wouldn't happen to people who already have it installed), but I suppose there is probably someone out here it'd affect.
