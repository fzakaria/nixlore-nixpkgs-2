From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.packages.linux_4_4: drop
Date: Fri, 11 Feb 2022 18:02:51 +0000
Message-ID: <159237.c1036472561@nixpkgs.nixlore.dev>
In-Reply-To: <159237@nixpkgs.nixlore.dev>
References: <159237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159237#issuecomment-1036472561
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we could probably just do aliases in `aliases.nix`. But then that would be a throw in `pkgs/top-level/linux-kernels.nix`
