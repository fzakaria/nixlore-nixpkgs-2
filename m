From: "theGeekPirate" <theGeekPirate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NSS issue prevent apps to connect anymore
Date: Thu, 30 Jul 2020 02:37:33 +0000
Message-ID: <93955.c666050717@nixpkgs.nixlore.dev>
In-Reply-To: <93955@nixpkgs.nixlore.dev>
References: <93955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93955#issuecomment-666050717
X-GitHub-Login: theGeekPirate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do overlays work and is this the appropriate quick fix for someone like me waiting for a PR to be merged into unstable?

The simplest solution is to use the stable version of whichever application(s) is/are causing you trouble until https://github.com/NixOS/nixpkgs/pull/94188 is merged.
