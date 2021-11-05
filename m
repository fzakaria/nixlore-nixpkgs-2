From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 21.11
Date: Fri, 05 Nov 2021 08:58:18 +0000
Message-ID: <144627.c961726145@nixpkgs.nixlore.dev>
In-Reply-To: <144627@nixpkgs.nixlore.dev>
References: <144627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144627#issuecomment-961726145
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell maintainers/scripts/check-hydra-by-maintainer.nix --argstr maintainer ma27`

Also there's a pending PR to directly integrate this into Hydra: https://github.com/NixOS/hydra/pull/743
