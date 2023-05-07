From: "repomansez" <repomansez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PANGO - Some fonts don't work on nixos 22.11
Date: Sun, 07 May 2023 16:49:17 +0000
Message-ID: <229585.c1537490450@nixpkgs.nixlore.dev>
In-Reply-To: <229585@nixpkgs.nixlore.dev>
References: <229585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229585#issuecomment-1537490450
X-GitHub-Login: repomansez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you able to try a build with [this patch](https://github.com/NixOS/nixpkgs/blob/adc7c6f1bbaa73cda26be2323353b63a05b42f61/pkgs/development/libraries/harfbuzz/default.nix#L48) removed?

Hi @risicle, I'm sorry but I ended up switching back to NixOS unstable and don't have the old generation to rollback to. However, if nobody else is getting this issue then it was probably something I messed up myself and this issue could be considered as solved.
