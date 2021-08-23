From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] pythonPackages.pillow-simd: revert update to 8.1.2
Date: Mon, 23 Aug 2021 11:23:00 +0000
Message-ID: <135436.c903678232@nixpkgs.nixlore.dev>
In-Reply-To: <135436@nixpkgs.nixlore.dev>
References: <135436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135436#issuecomment-903678232
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because it was actually pillow source that is fetched.

So right now pillow is equal to pillow-simd. Fixing that the right source is used.
