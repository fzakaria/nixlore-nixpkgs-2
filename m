From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: use the correct ZFS version
Date: Wed, 22 Mar 2023 14:55:00 +0000
Message-ID: <195805.c1479716494@nixpkgs.nixlore.dev>
In-Reply-To: <195805@nixpkgs.nixlore.dev>
References: <195805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195805#issuecomment-1479716494
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Therefore building GRUB against zfsUnstable would not affect GRUB support for ZFS in any way.

That may be the case but I also think that a test would be nice.
Yesterday I looked into how to do that again and I think I found a way. I'll make another PR to add the test when I find some time.
