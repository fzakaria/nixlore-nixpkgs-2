From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {,nixos/}rkvm: init
Date: Fri, 06 Oct 2023 15:48:47 +0000
Message-ID: <250792.c1750960913@nixpkgs.nixlore.dev>
In-Reply-To: <250792@nixpkgs.nixlore.dev>
References: <250792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250792#issuecomment-1750960913
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is weird that `nixosTests.rkvm` on aarch64-linux fails but `rkvm, rkvm.passthru.tests` on aarch64-linux succeeds.

@ofborg test rkvm
