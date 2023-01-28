From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: if isStatic && atLeast210 then --enable-embedded-sandbox-shell
Date: Sat, 28 Jan 2023 03:25:26 +0000
Message-ID: <212304.c1407272801@nixpkgs.nixlore.dev>
In-Reply-To: <212304@nixpkgs.nixlore.dev>
References: <212304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212304#issuecomment-1407272801
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build pkgsCross.powernv.nixStatic
@ofborg build pkgsCross.mips64el-linux-gnuabi64.nixStatic
