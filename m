From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.surepy: 0.5.0 -> 0.6.0
Date: Wed, 05 May 2021 13:35:54 +0000
Message-ID: <121732.c832692755@nixpkgs.nixlore.dev>
In-Reply-To: <121732@nixpkgs.nixlore.dev>
References: <121732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121732#issuecomment-832692755
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `postPatch` phase in surepy looks outdated.

https://github.com/benleb/surepy/commit/f0bfffa32aaf07e5285db68395d64f59e6ca9873
