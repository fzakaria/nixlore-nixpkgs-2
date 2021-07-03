From: "dan4ik605743" <dan4ik605743@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-bin: init at 89.0.2-1
Date: Sat, 03 Jul 2021 16:33:14 +0000
Message-ID: <129081.c873434007@nixpkgs.nixlore.dev>
In-Reply-To: <129081@nixpkgs.nixlore.dev>
References: <129081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129081#issuecomment-873434007
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In nixpkgs it is preferable to build the package from source, rather than using the prebuilt-binary that it also ships with.
> Nix/NixOS is a source based package manager/distribution (just like gentoo), that just happens to have a binary cache that caches the results of the binaries that Hydra compiled from source.

I.e. There is a possibility of assembly-collect. No-binary, appimage, etc. Did I understand correctly?
