From: "lobre" <lobre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: tailwindcss cli
Date: Mon, 13 Dec 2021 09:01:08 +0000
Message-ID: <149333.c992246122@nixpkgs.nixlore.dev>
In-Reply-To: <149333@nixpkgs.nixlore.dev>
References: <149333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149333#issuecomment-992246122
X-GitHub-Login: lobre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know by any chance why tailwindcss still does not appear on https://search.nixos.org/packages (unstable channel), while I can properly install it with `nix-env -iA nixpkgs.nodePackages.tailwindcss`?

The `nixpkgs-unstable` channel is correctly built of what I can see: https://status.nixos.org/

Is there anything special blocking me from finding it? Maybe there is a delay before it shows up on search.nixos.org.
