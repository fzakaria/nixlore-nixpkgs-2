From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outputcheck: init at 0.4.2
Date: Mon, 18 Sep 2023 03:20:58 +0000
Message-ID: <255738.c1722702156@nixpkgs.nixlore.dev>
In-Reply-To: <255738@nixpkgs.nixlore.dev>
References: <255738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255738#issuecomment-1722702156
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `buildPythonApplication`.

I found a few packages that might be helpful.
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ji/jinja2-cli/package.nix
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/zx/zxpy/package.nix
