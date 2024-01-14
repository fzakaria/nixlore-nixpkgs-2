From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packages using NIXOS_OZONE_WL need wayland dep.
Date: Sun, 14 Jan 2024 21:18:07 +0000
Message-ID: <206744.c1891074954@nixpkgs.nixlore.dev>
In-Reply-To: <206744@nixpkgs.nixlore.dev>
References: <206744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206744#issuecomment-1891074954
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This does not seem to have been resolved with 1Password. Also adding an overlay to rpath or runtimeDependencies for it does not allow the configuration to be created.

This is on purpose (https://github.com/NixOS/nixpkgs/pull/237925)
