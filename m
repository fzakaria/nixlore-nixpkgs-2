From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2_xen: pull upstream fix for binutils-2.36
Date: Sun, 21 Nov 2021 22:57:54 +0000
Message-ID: <146927.c974913273@nixpkgs.nixlore.dev>
In-Reply-To: <146927@nixpkgs.nixlore.dev>
References: <146927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146927#issuecomment-974913273
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, so binutils is still at 2.35 in master, so that's why there's no failures at the moment.

I don't have a way to test `grub2_xen` specifically, but otherwise it looks good.
