From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sat, 05 Jun 2021 02:12:39 +0000
Message-ID: <124095.c855167616@nixpkgs.nixlore.dev>
In-Reply-To: <124095@nixpkgs.nixlore.dev>
References: <124095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124095#issuecomment-855167616
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/darwin-maintainers The tarball jobs chokes on `darwin-arm64` attribute..

> attribute 'darwin-arm64' missing, at /build/source/pkgs/tools/networking/ngrok-2/default.nix:14:19

https://hydra.nixos.org/build/144759321
