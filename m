From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: Add mirroredBoots
Date: Fri, 20 Feb 2026 22:36:04 +0000
Message-ID: <246897.c3937475229@nixpkgs.nixlore.dev>
In-Reply-To: <246897@nixpkgs.nixlore.dev>
References: <246897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246897#issuecomment-3937475229
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeverBehave i dropped this for lanzaboote for secure boot, not mirroring.

However they have since merged installing to multiple partitions <https://github.com/nix-community/lanzaboote/commit/152e797153eab8a423ed30061aceae31a201e64e>

I would assume the best course of action would be to help with getting lanzaboote into a upstreamable version. As that would bring all the other improvements the lanzaboote team has done with it
