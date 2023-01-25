From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] wine: 7.x -> 8.x
Date: Wed, 25 Jan 2023 21:52:42 +0000
Message-ID: <212645.c1404274446@nixpkgs.nixlore.dev>
In-Reply-To: <212645@nixpkgs.nixlore.dev>
References: <212645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212645#issuecomment-1404274446
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Bumped `winePackages.wayland` as well (seems like a good idea after dropping some of the support flags)
* Some additional cleanups / commit message fixes
* Cherry-picked https://github.com/NixOS/nixpkgs/pull/208254
