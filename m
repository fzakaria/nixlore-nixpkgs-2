From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux 5.15 is not building
Date: Sun, 07 Nov 2021 19:32:17 +0000
Message-ID: <144894.c962667620@nixpkgs.nixlore.dev>
In-Reply-To: <144894@nixpkgs.nixlore.dev>
References: <144894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144894#issuecomment-962667620
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #include <net/ipx.h>

IPX was removed from 5.15 - https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/include/net?id=6c9b40844751ea30c72f7a2f92f4d704bc6b2927
