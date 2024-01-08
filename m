From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lirc: Remove socket activation
Date: Mon, 08 Jan 2024 22:44:20 +0000
Message-ID: <226500.c1881939004@nixpkgs.nixlore.dev>
In-Reply-To: <226500@nixpkgs.nixlore.dev>
References: <226500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226500#issuecomment-1881939004
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do you want to remove the socket activation?
The lirc project has also defined a socket activation:
https://sourceforge.net/p/lirc/git/ci/master/tree/systemd/lircd.socket
