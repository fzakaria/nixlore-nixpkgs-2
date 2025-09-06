From: "mskiptr" <mskiptr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LuaLaTeX luaotfload fails to find a font
Date: Sat, 06 Sep 2025 22:32:42 +0000
Message-ID: <180639.c3263260817@nixpkgs.nixlore.dev>
In-Reply-To: <180639@nixpkgs.nixlore.dev>
References: <180639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180639#issuecomment-3263260817
X-GitHub-Login: mskiptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems quite similar to <https://gitlab.alpinelinux.org/alpine/aports/-/issues/16667>. If `nixpkgs` uses LuaLaTeX ≥ 7606, then this issue has most likely been resolved upstream and the workarounds are no longer needed.
