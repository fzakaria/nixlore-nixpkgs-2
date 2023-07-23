From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: remove fixCmakeFiles
Date: Sun, 23 Jul 2023 22:13:51 +0000
Message-ID: <232522.c1646972734@nixpkgs.nixlore.dev>
In-Reply-To: <232522@nixpkgs.nixlore.dev>
References: <232522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232522#issuecomment-1646972734
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, on `*-linux` I see risk for use cases like `nix-shell` on non-NixOS.

hmmm, not sure if we can just chance that and hope for the best?



> I'm not a darwin person, but AFAIK sandbox is still not enabled in there by default and `/usr` and `/opt` paths seem in use on those systems (for non-nix stuff).

Can someone more firm in darwin comment on that?
