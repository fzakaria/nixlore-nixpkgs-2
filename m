From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails with getting attributes of path /nix/store/...: No such file or directory
Date: Sun, 20 Jun 2021 09:21:57 +0000
Message-ID: <126141.c864524742@nixpkgs.nixlore.dev>
In-Reply-To: <126141@nixpkgs.nixlore.dev>
References: <126141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126141#issuecomment-864524742
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did anyone figure this out? I've only be able to complete the installation by commeting out sections of the confiuration; once booted into the new system it worked. The problem must be with `nixos-install` and not nix in general.
