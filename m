From: "jaen" <jaen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.18.0 -> 9.18.1
Date: Sun, 27 Mar 2022 14:31:03 +0000
Message-ID: <164528.c1079943418@nixpkgs.nixlore.dev>
In-Reply-To: <164528@nixpkgs.nixlore.dev>
References: <164528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164528#issuecomment-1079943418
X-GitHub-Login: jaen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 what I mean is that when I updated my system, nix tried to install bind 9.18.0, which failed.It also seems to fail in hydra – https://hydra.nixos.org/build/168894692. Not 100% sure if I had the exact same failure. And using package from this PR it worked correctly.

Anyway, I have just noticed that this PR was already merged – https://github.com/NixOS/nixpkgs/pull/164586 – so this one can be probably closed?
