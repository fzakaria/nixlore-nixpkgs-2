From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree(fix): repair makeFlags to properly reference available C compiler (nixos-unstable fix)
Date: Tue, 16 Nov 2021 11:25:28 +0000
Message-ID: <146227.c970177355@nixpkgs.nixlore.dev>
In-Reply-To: <146227@nixpkgs.nixlore.dev>
References: <146227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146227#issuecomment-970177355
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently `master` has fixes for this too: https://github.com/NixOS/nixpkgs/tree/master/pkgs/tools/system/tree . They look different and I'm not sure if my solution will work across host systems or for cross-compilation. I'll leave the best solution to the package maintainer.
