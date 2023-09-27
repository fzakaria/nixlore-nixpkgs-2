From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jax: remove pytest-xdist
Date: Wed, 27 Sep 2023 10:17:33 +0000
Message-ID: <255992.c1737115595@nixpkgs.nixlore.dev>
In-Reply-To: <255992@nixpkgs.nixlore.dev>
References: <255992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255992#issuecomment-1737115595
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, with this commit it started to fail on Hydra I think:
https://hydra.nixos.org/job/nixpkgs/trunk/python310Packages.jax.x86_64-linux
