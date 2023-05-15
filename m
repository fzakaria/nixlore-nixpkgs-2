From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ruff-lsp: 0.0.24 -> 0.0.27
Date: Mon, 15 May 2023 10:42:37 +0000
Message-ID: <231968.rc1193657845@nixpkgs.nixlore.dev>
In-Reply-To: <231968.patch.80c0a5deb914@nixpkgs.nixlore.dev>
References: <231968@nixpkgs.nixlore.dev> <231968.patch.80c0a5deb914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231968#discussion_r1193657845
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ruff-lsp/default.nix b/pkgs/development/python-modules/ruff-lsp/default.nix

Do we really only run tests on darwin? That sounds wrong.
