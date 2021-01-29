From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] [20.09] Staging next
Date: Fri, 29 Jan 2021 19:35:55 +0000
Message-ID: <111020.c770006557@nixpkgs.nixlore.dev>
In-Reply-To: <111020@nixpkgs.nixlore.dev>
References: <111020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111020#issuecomment-770006557
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified with `nix-build -A linuxPackages.zfs -A linuxPackages.zfsUnstable -A linuxPackages_latest.zfs -A linuxPackages_latest.zfsUnstable` and `nix-build ./nixos/tests/zfs.nix`.
