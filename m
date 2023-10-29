From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Calckey
Date: Sun, 29 Oct 2023 13:46:05 +0000
Message-ID: <217248.c1784117921@nixpkgs.nixlore.dev>
In-Reply-To: <217248@nixpkgs.nixlore.dev>
References: <217248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217248#issuecomment-1784117921
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I've discovered a working version of [pnpm2nix](https://github.com/nzbr/pnpm2nix-nzbr), and it works really well:
Usage example: https://github.com/tlm-solutions/kindergarten/blob/c24b8b3700658dd56ec163941a7e604eae0575c9/derivation.nix
Maybe this would help, but I don't know, how it is about using external tooling in nixpkgs? Maybe this version of pnpm2nix would have to be merged into nixpkgs?
