From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smlnj: fix x86_64-darwin build
Date: Sat, 26 Jun 2021 15:10:54 +0000
Message-ID: <128204.c869016440@nixpkgs.nixlore.dev>
In-Reply-To: <128204@nixpkgs.nixlore.dev>
References: <128204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128204#issuecomment-869016440
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Three packages (`jonprl`, `celf`, `twelf`) use `smlnjBootstrap` on Darwin, should those be updated to use `smlnj`?
