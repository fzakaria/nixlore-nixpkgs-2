From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: forward prePatch, postPatch and postBuild to vendoring
Date: Mon, 30 Jan 2023 11:15:56 +0000
Message-ID: <212800.c1408437857@nixpkgs.nixlore.dev>
In-Reply-To: <212800@nixpkgs.nixlore.dev>
References: <212800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212800#issuecomment-1408437857
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is causing issue with: https://github.com/Mic92/sops-nix/blob/b6ab3c61e2ca5e07d1f4eb1b67304e2670ea230c/pkgs/sops-install-secrets/default.nix#L20

cc @Mic92
