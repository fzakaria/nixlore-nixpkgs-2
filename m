From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11: 515.65.01 -> 515.76
Date: Sat, 22 Oct 2022 19:59:00 +0000
Message-ID: <195843.c1287899403@nixpkgs.nixlore.dev>
In-Reply-To: <195843@nixpkgs.nixlore.dev>
References: <195843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195843#issuecomment-1287899403
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the sake of completeness of the example I posted, you should do a `nix-channel --update nixos-unstable` when adding a new channel like `nixos-unstable` since `--add` just adds the channel url to a channel list file.
