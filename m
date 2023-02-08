From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mariadb: fix musl, make Numa optional; pmdk: remove
Date: Wed, 08 Feb 2023 13:28:18 +0000
Message-ID: <214981.c1422601541@nixpkgs.nixlore.dev>
In-Reply-To: <214981@nixpkgs.nixlore.dev>
References: <214981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214981#issuecomment-1422601541
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, should be fine. I ran nixpkgs review and a bunch of things (e.g. amarok) failed to build, but they all seem unrelated.

Edit: and ofborg is unhappy, because of some python thing the testrunner depends on. great.
