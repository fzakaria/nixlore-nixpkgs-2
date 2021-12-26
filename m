From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: disable debug info on aarch64-linux
Date: Sun, 26 Dec 2021 14:34:04 +0000
Message-ID: <152218.c1001191999@nixpkgs.nixlore.dev>
In-Reply-To: <152218@nixpkgs.nixlore.dev>
References: <152218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152218#issuecomment-1001191999
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, 20% increase in .debug isn't negligible.  Maybe the very different design of the instruction set is related.
