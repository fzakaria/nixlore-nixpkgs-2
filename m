From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python updates 2023-07-18
Date: Wed, 19 Jul 2023 22:40:18 +0000
Message-ID: <244135.c1642857660@nixpkgs.nixlore.dev>
In-Reply-To: <244135@nixpkgs.nixlore.dev>
References: <244135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244135#issuecomment-1642857660
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `python3.pkgs.aiohttp` fails to build for me

that looks a bit like when we tried to pytest-xdist.

For me locally it builds, so it is definitely flaky.
