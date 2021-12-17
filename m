From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake/lib.nixosSystem: add `_file`-keys for error-location if needed
Date: Fri, 17 Dec 2021 08:54:12 +0000
Message-ID: <129924.c996543883@nixpkgs.nixlore.dev>
In-Reply-To: <129924@nixpkgs.nixlore.dev>
References: <129924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129924#issuecomment-996543883
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason for having this in `flake.nix` rather than `nixos/lib/eval-config.nix`? It seems to work the same.
