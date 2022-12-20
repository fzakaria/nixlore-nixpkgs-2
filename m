From: "jboyens" <jboyens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clisp fails to build
Date: Tue, 20 Dec 2022 06:38:06 +0000
Message-ID: <206958.c1358903805@nixpkgs.nixlore.dev>
In-Reply-To: <206958@nixpkgs.nixlore.dev>
References: <206958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206958#issuecomment-1358903805
X-GitHub-Login: jboyens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to build just fine on `master` (ee986012fe5e9f65f3d953a47f375349bff8cf25), and on `staging` (5b18bcaf8121d01897855ae0ef373f9df5d78300), but fails on `nixos-unstable` (04f574a1c0fde90b51bf68198e2297ca4e7cccf4).

For the life of me, I can't see any difference between the branches that stands out as a culprit here.
