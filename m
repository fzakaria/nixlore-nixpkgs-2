From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sticky: fix updateScript
Date: Sat, 10 Sep 2022 11:33:19 +0000
Message-ID: <190662.c1242710553@nixpkgs.nixlore.dev>
In-Reply-To: <190662@nixpkgs.nixlore.dev>
References: <190662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190662#issuecomment-1242710553
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please add gitUpdater to args and test the changes with `nix-shell maintainers/scripts/update.nix --argstr package sticky`
