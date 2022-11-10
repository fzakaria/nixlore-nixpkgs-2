From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-web: convert to buildNpmPackage
Date: Thu, 10 Nov 2022 15:31:12 +0000
Message-ID: <200475.c1310467229@nixpkgs.nixlore.dev>
In-Reply-To: <200475@nixpkgs.nixlore.dev>
References: <200475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200475#issuecomment-1310467229
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was talking about packages inside nixpkgs. I think all of them can have their own `node-deps.nix`, and we could forgo the global `node-packages.nix`? (This is complete speculation)
