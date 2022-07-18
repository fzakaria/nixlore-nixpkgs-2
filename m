From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/81] treewide: Default openssl version to 3.0
Date: Mon, 18 Jul 2022 15:29:31 +0000
Message-ID: <150093.c1187644460@nixpkgs.nixlore.dev>
In-Reply-To: <150093@nixpkgs.nixlore.dev>
References: <150093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150093#issuecomment-1187644460
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, tell me when you think it's a good moment to add more platforms.

I think we can go ahead and enable this for darwin as well. Probably for both x86_64 and aarch64. On Linux as well.

IMO this is mostly ready, although this is my first tree-wide change of this magnitude, so maybe I'm missing something.
