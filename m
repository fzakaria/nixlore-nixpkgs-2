From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixVersions.stable: 2.15 -> 2.17
Date: Sun, 06 Aug 2023 16:40:01 +0000
Message-ID: <247475.c1666915226@nixpkgs.nixlore.dev>
In-Reply-To: <247475@nixpkgs.nixlore.dev>
References: <247475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247475#issuecomment-1666915226
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

briefly checked:
- nurl - good, ~~unpinned nix~~ nix can be unpinned (`nixVersions.unstable` -> `nix`) because all the bugfix patches are now in stable
- nix-init - good
- nix-update - good
- nixpkgs-review - good
