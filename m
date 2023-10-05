From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MacOS compatible mktemp in cc-wrapper
Date: Thu, 05 Oct 2023 08:28:13 +0000
Message-ID: <258608.r1659206794@nixpkgs.nixlore.dev>
In-Reply-To: <258608@nixpkgs.nixlore.dev>
References: <258608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258608#pullrequestreview-1659206794
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Same thing is done in the prefetch scripts https://github.com/NixOS/nixpkgs/blob/a61a2f7b7dd78f1c78cc12baa6f27f88b3bf7ce1/pkgs/build-support/fetchhg/nix-prefetch-hg#L46

https://man7.org/linux/man-pages/man1/mktemp.1.html

Reviewed-by: Artturin <Artturin@users.noreply.github.com>
