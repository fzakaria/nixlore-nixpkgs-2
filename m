From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmod: drop darwin support
Date: Sun, 24 Jul 2022 16:53:41 +0000
Message-ID: <182714.c1193355775@nixpkgs.nixlore.dev>
In-Reply-To: <182714@nixpkgs.nixlore.dev>
References: <182714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182714#issuecomment-1193355775
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing `kmod` from darwin depends took very little: https://github.com/NixOS/nixpkgs/pull/182720

@matthewbauer as an author of https://github.com/NixOS/nixpkgs/commit/7a2c07d29bf9bb7582e5df2dfcb879278d65a8e8 WDYT of dropping `darwin` support for `kmod` in `nixpkgs`?
