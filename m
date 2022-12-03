From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Xaw3d: use xorg.* packages directly instead of xlibsWrapper indirection
Date: Sat, 03 Dec 2022 15:42:59 +0000
Message-ID: <204293.c1336185593@nixpkgs.nixlore.dev>
In-Reply-To: <204293@nixpkgs.nixlore.dev>
References: <204293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204293#issuecomment-1336185593
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> emacsPackages.khalel
> emacsPackages.ligo-mode

Both already fail on `master` as their checksums don't match fetched files.
