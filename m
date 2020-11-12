From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.wireguard: 1.0.20200908 -> 1.0.20201112
Date: Thu, 12 Nov 2020 12:47:11 +0000
Message-ID: <103600.r529052151@nixpkgs.nixlore.dev>
In-Reply-To: <103600@nixpkgs.nixlore.dev>
References: <103600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103600#pullrequestreview-529052151
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- `nixpkgs-review pr 103600` passes :ok:
- `nix build -f . pkgs.nixosTests.wiregard` passes :ok:
- confirmed I get a matching `sha256` for `src` on my machine :ok: 

lgtm :sparkles:

Reviewed-by: d-xo <d-xo@users.noreply.github.com>
