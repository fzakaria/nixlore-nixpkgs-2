From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: disable sim by default
Date: Sun, 30 Jul 2023 19:15:59 +0000
Message-ID: <245513.c1657245430@nixpkgs.nixlore.dev>
In-Reply-To: <245513@nixpkgs.nixlore.dev>
References: <245513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245513#issuecomment-1657245430
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot. Can you also revert https://github.com/NixOS/nixpkgs/pull/226134 and instead add an alias for gdbHostCpuOnly and point to the size issue of gdb now being solved
