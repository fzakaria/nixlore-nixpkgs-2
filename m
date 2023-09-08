From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: migrate to CUDA redist from CUDA Toolkit
Date: Fri, 08 Sep 2023 04:22:51 +0000
Message-ID: <249259.c1711054338@nixpkgs.nixlore.dev>
In-Reply-To: <249259@nixpkgs.nixlore.dev>
References: <249259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249259#issuecomment-1711054338
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on a new PR I've opened here: https://github.com/NixOS/nixpkgs/pull/253951.

Drops an additional 1GB or so from the closure.
