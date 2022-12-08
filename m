From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crosvm: warn that NIX_CFLAGS_COMPILE will break the build
Date: Thu, 08 Dec 2022 03:13:16 +0000
Message-ID: <204694.c1341927446@nixpkgs.nixlore.dev>
In-Reply-To: <204694@nixpkgs.nixlore.dev>
References: <204694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204694#issuecomment-1341927446
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anybody stumbles across this, the fix is in:

* https://github.com/NixOS/nixpkgs/pull/205086
* https://github.com/NixOS/nixpkgs/pull/205091
