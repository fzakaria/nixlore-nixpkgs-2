From: "permahorse" <permahorse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: exit status 1 nixos-rebuild fails
Date: Thu, 15 Jun 2023 09:54:42 +0000
Message-ID: <223579.c1592734357@nixpkgs.nixlore.dev>
In-Reply-To: <223579@nixpkgs.nixlore.dev>
References: <223579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223579#issuecomment-1592734357
X-GitHub-Login: permahorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What filesystems are you using

I'm on ZFS on root too!

> You need to `git cherry-pick -m 1 9a72e98f02` in order to `nix build` systemd at that commit.

I'm not that familiar with nixos to know how to make it build systemd from my own repo...
