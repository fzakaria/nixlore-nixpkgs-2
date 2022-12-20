From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packages using NIXOS_OZONE_WL need wayland dep.
Date: Tue, 20 Dec 2022 08:34:37 +0000
Message-ID: <206744.c1359003882@nixpkgs.nixlore.dev>
In-Reply-To: <206744@nixpkgs.nixlore.dev>
References: <206744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206744#issuecomment-1359003882
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should fix all packages that use our electron binary: https://github.com/NixOS/nixpkgs/pull/206978 i.e. element-desktop
