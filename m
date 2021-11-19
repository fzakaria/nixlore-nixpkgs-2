From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yambar: build with dual support, both wayland and x11
Date: Fri, 19 Nov 2021 01:14:54 +0000
Message-ID: <146568.c973638796@nixpkgs.nixlore.dev>
In-Reply-To: <146568@nixpkgs.nixlore.dev>
References: <146568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146568#issuecomment-973638796
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@polykernel https://github.com/NixOS/nixpkgs/pull/133083

@mhwombat if this pr is accepted then please remove the change made in the above pr from all-packages.nix and rl-2111.section.md and then run `./nixos/doc/manual/md-to-db.sh`
