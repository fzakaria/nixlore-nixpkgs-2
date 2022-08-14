From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-stage-1: unify initrd fstab generation logic with system fstab
Date: Sun, 14 Aug 2022 16:58:30 +0000
Message-ID: <186163.c1214414878@nixpkgs.nixlore.dev>
In-Reply-To: <186163@nixpkgs.nixlore.dev>
References: <186163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186163#issuecomment-1214414878
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You forgot the `/sysroot` part, otherwise looks promising.
