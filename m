From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kak-lsp: 8.0.0 -> 9.0.0
Date: Tue, 26 Jan 2021 04:22:40 +0000
Message-ID: <110663.c767286840@nixpkgs.nixlore.dev>
In-Reply-To: <110663@nixpkgs.nixlore.dev>
References: <110663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110663#issuecomment-767286840
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you reuse the top-level kak-lsp package like it is done for parinfer-rust and rep?

Sorry, I'm confused. This PR (the latest commit) changes the file `pkgs/tools/misc/kak-lsp/default.nix` and that file is already referenced in `pkgs/top-level/all-packages.nix`. If this is not what you expect, then could you please elaborate ?

Thanks!
