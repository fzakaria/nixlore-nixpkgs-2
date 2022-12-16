From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dxvk: 1.10.3 -> 2.0
Date: Fri, 16 Dec 2022 10:42:45 +0000
Message-ID: <200618.r1220626685@nixpkgs.nixlore.dev>
In-Reply-To: <200618@nixpkgs.nixlore.dev>
References: <200618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200618#pullrequestreview-1220626685
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Curiosity: Do we have this in store only for people to easily copy it inside their WINEPREFIX? We can't even use it with the `setup* --symlink` unless you add it to an impure directory like `hardware.opengl.extraPackages` or a FHS…

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
