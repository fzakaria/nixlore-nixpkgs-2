From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass: fix impurity which breaks gopass after 'nix-store --gc'
Date: Mon, 14 Dec 2020 21:29:25 +0000
Message-ID: <106881.c744722076@nixpkgs.nixlore.dev>
In-Reply-To: <106881@nixpkgs.nixlore.dev>
References: <106881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106881#issuecomment-744722076
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Once (if) upstream fixes this issue, this cruft can be removed.

The only thing that upstream is doing right now is completely screwing up the whole project. I know how harsh that sounds, but they're literally reordering contents of secrets.
