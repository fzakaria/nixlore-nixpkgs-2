From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhd: pill upstream fix for gcc-13
Date: Fri, 06 Oct 2023 11:15:53 +0000
Message-ID: <259354.c1750438784@nixpkgs.nixlore.dev>
In-Reply-To: <259354@nixpkgs.nixlore.dev>
References: <259354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259354#issuecomment-1750438784
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where did you observe it?

I use a local patch against `nixpkgs` to use `gcc-13` by default for all packages and this build failure popped up when I ran a rebuild test for a loosely related package.
