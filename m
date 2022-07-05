From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs 2.15 fails to build with kernel 5.18.6
Date: Tue, 05 Jul 2022 23:01:05 +0000
Message-ID: <179551.c1175584281@nixpkgs.nixlore.dev>
In-Reply-To: <179551@nixpkgs.nixlore.dev>
References: <179551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179551#issuecomment-1175584281
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successfully builds with #180275 (which includes a backport to the WERROR skipping from unstable, and is on the way to `release-22.05`).
