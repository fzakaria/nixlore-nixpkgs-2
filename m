From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LD_PRELOAD in electron wrapper breaks unwrapped commands called by obsidian.
Date: Mon, 21 Mar 2022 18:55:55 +0000
Message-ID: <165148.c1074291166@nixpkgs.nixlore.dev>
In-Reply-To: <165148@nixpkgs.nixlore.dev>
References: <165148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165148#issuecomment-1074291166
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why don't you use git from nixpkgs (e.g. `nix-shell -p obsidian git`)?
