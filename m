From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] convos: 5.00 -> 5.11
Date: Wed, 20 Jan 2021 09:04:40 +0000
Message-ID: <110054.c763451636@nixpkgs.nixlore.dev>
In-Reply-To: <110054@nixpkgs.nixlore.dev>
References: <110054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110054#issuecomment-763451636
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm able to reproduce this problem on my darwin x64 running macOS 10.15.7 under `nixpkgs-review`, however `nix-build -A convos` and `nix-build -A perlPackages.Mojolicious` works fine. Some sandboxing on darwin seems to cause problems binding to localhost I think.

I think this, too.
