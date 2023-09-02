From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] waf: fix cross-compilation
Date: Sat, 02 Sep 2023 02:49:40 +0000
Message-ID: <252874.c1703660208@nixpkgs.nixlore.dev>
In-Reply-To: <252874@nixpkgs.nixlore.dev>
References: <252874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252874#issuecomment-1703660208
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes evaluating `pkgsCross.armv7l-hf-multiplatform.python3Packages.cairosvg`. I'm currently checking whether it builds.
