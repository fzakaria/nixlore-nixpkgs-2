From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] waf: fix cross-compiling by not overriding python in all-packages.nix
Date: Sat, 16 Oct 2021 03:54:45 +0000
Message-ID: <141821.c944850436@nixpkgs.nixlore.dev>
In-Reply-To: <141821@nixpkgs.nixlore.dev>
References: <141821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141821#issuecomment-944850436
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM. Would setting strictDeps help avoid regressions?

yes i think so.
