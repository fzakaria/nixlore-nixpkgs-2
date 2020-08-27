From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Thu, 27 Aug 2020 15:25:40 +0000
Message-ID: <89775.c682019764@nixpkgs.nixlore.dev>
In-Reply-To: <89775@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#issuecomment-682019764
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have managed to build an APK from [our repo](https://github.com/status-im/status-react) using 1f930f80c1d407734b19dcf67d9e7d7fce8b985e commit from this PR and tested it myself. Everything works.

I've built it both on NixOS and on Debian with Nix installed. Both worked fine.

This is some great work @numinit, I appreciate you cleaning up this package.
