From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: disable sim by default
Date: Mon, 07 Aug 2023 09:00:18 +0000
Message-ID: <245513.c1667472762@nixpkgs.nixlore.dev>
In-Reply-To: <245513@nixpkgs.nixlore.dev>
References: <245513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245513#issuecomment-1667472762
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks a lot. Can you also revert #226134 and instead add an alias for gdbHostCpuOnly and point to the size issue of gdb now being solved

I'll first wait for this to reach master and will restore the multi-target by default.
