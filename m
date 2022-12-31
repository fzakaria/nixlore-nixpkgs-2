From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] urbit: 0.7.3 -> 1.15
Date: Sat, 31 Dec 2022 16:01:15 +0000
Message-ID: <208483.c1368245699@nixpkgs.nixlore.dev>
In-Reply-To: <208483@nixpkgs.nixlore.dev>
References: <208483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208483#issuecomment-1368245699
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, is not copy-paste, effectively upstream goal is much more wide: static binaries, cross build, release tarballs, debug builds, test networks and more.

I have extracted only minimal for binary build. Mainly libs ( some urbit owned, some vendored and some other override from nixpkgs).
