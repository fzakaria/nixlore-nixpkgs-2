From: "PedroRegisPOAR" <PedroRegisPOAR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add meta.mainProgram
Date: Tue, 04 Jan 2022 04:27:39 +0000
Message-ID: <153425.c1004521235@nixpkgs.nixlore.dev>
In-Reply-To: <153425@nixpkgs.nixlore.dev>
References: <153425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153425#issuecomment-1004521235
X-GitHub-Login: PedroRegisPOAR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Waiting for end of:
```bash
TO_NIXPKGS_CLONE="~/some-folder"
mkdir -pv "$TO_NIXPKGS_CLONE" \
&& nix flake clone github:PedroRegisPOAR/nixpkgs/nixpkgs-unstable --dest "$TO_NIXPKGS_CLONE" \
&& cd "$TO_NIXPKGS_CLONE" \
&& nix run nixpkgs#nixpkgs-review pr 153425
```
