From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pynvim: fix & adopt
Date: Mon, 12 Jun 2023 14:51:15 +0000
Message-ID: <237357.r1475132800@nixpkgs.nixlore.dev>
In-Reply-To: <237357@nixpkgs.nixlore.dev>
References: <237357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237357#pullrequestreview-1475132800
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM: `nix run github:nixos/nixpkgs?ref=pull/237357/head#neovim -- -c checkhealth` does not show the import error for greenlet from #237311

Reviewed-by: lucc <lucc@users.noreply.github.com>
