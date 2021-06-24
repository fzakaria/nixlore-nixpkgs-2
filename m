From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] plasma5: 5.21.5 -> 5.22
Date: Thu, 24 Jun 2021 13:02:38 +0000
Message-ID: <127389.c867618454@nixpkgs.nixlore.dev>
In-Reply-To: <127389@nixpkgs.nixlore.dev>
References: <127389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127389#issuecomment-867618454
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's working fine here now! Both `plasma-systemmonitor` and monitoring widgets.
I wouldn't use it, but it seems old `ksysguard` is still available on plasma 5.22, not sure why its source didn't get picked up:
https://github.com/archlinux/svntogit-packages/blob/packages/ksysguard/trunk/PKGBUILD
