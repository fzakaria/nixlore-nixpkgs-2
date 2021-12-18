From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.dask-image: 0.6.0 -> 2021.12.0
Date: Sat, 18 Dec 2021 14:36:59 +0000
Message-ID: <151147.c997211255@nixpkgs.nixlore.dev>
In-Reply-To: <151147@nixpkgs.nixlore.dev>
References: <151147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151147#issuecomment-997211255
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We still have a test failure on aarch64-linux, so I've opened https://github.com/dask/dask-image/issues/256 upstream.

However that's nothing new and `nixpkgs-review` happy for me on macos 10.15 & nixos x86_64.
