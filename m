From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kernel: Added optional support for consoleLogLevel
Date: Sat, 20 Jul 2024 09:44:52 +0000
Message-ID: <246342.c2241064952@nixpkgs.nixlore.dev>
In-Reply-To: <246342@nixpkgs.nixlore.dev>
References: <246342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246342#issuecomment-2241064952
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a an error on the newline:
```
nixos/modules/system/boot/kernel.nix:
	Wrong line endings or new final newline
``` 
(https://github.com/NixOS/nixpkgs/actions/runs/10018815537/job/27694610286?pr=246342)
