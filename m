From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dduper build of btrfs-progs-5.18 fails rejected patch
Date: Wed, 13 Jul 2022 06:43:31 +0000
Message-ID: <175730.c1182829115@nixpkgs.nixlore.dev>
In-Reply-To: <175730@nixpkgs.nixlore.dev>
References: <175730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175730#issuecomment-1182829115
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the only thing nixpkgs can do to get this working is make it use an old version of `btrfs-progs`, rather than the current one in nixpkgs.
