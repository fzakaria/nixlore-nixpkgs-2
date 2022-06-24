From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improving NixOS support of flake
Date: Fri, 24 Jun 2022 16:13:55 +0000
Message-ID: <178837.c1165724809@nixpkgs.nixlore.dev>
In-Reply-To: <178837@nixpkgs.nixlore.dev>
References: <178837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178837#issuecomment-1165724809
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If the installation process involves a long building process, bar-with-logs is more suitable than the default bar log format. nix already has an option -L or --print-build-logs, but nixos-rebuild provides no way to supply such an option.
>
> `nixos-rebuild -L` works just as you expect.

Sigh, somehow I missed something, yes it does >_<
