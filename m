From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] treewide: Add `meta.pkgConfigModules` to a few packages
Date: Sat, 11 Feb 2023 19:57:04 +0000
Message-ID: <215844.c1426864744@nixpkgs.nixlore.dev>
In-Reply-To: <215844@nixpkgs.nixlore.dev>
References: <215844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215844#issuecomment-1426864744
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good.

If everything is well documented and the error message explains itself, we might as well "risk it" at some point and let the one or two contributors who have a failing package deal with the little bit of extra work, especially if all the package are still in the hydra-tested set that's `defaultPkgConfigPackages`.
