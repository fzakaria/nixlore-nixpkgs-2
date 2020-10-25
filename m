From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tests: follow-up to the closure reduction PR
Date: Sun, 25 Oct 2020 08:42:10 +0000
Message-ID: <101598.c716112965@nixpkgs.nixlore.dev>
In-Reply-To: <101598@nixpkgs.nixlore.dev>
References: <101598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101598#issuecomment-716112965
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir yes, but do you think that `driverInteractive` is more explicit that `virtualisation.qemu.package = pkgs.qemu;`? From this line alone it's not clear what's going on.
