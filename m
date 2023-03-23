From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sudo nixos-rebuild switch --flake
Date: Thu, 23 Mar 2023 08:00:23 +0000
Message-ID: <222677.c1480743999@nixpkgs.nixlore.dev>
In-Reply-To: <222677@nixpkgs.nixlore.dev>
References: <222677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222677#issuecomment-1480743999
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's set automatically by `fonts.optimizeForVeryHighDPI`, which is set automatically by `hardware.video.hidpi`.
