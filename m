From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2: 1.5.1 -> 1.6.1
Date: Tue, 07 Mar 2023 11:11:39 +0000
Message-ID: <218707.c1457984054@nixpkgs.nixlore.dev>
In-Reply-To: <218707@nixpkgs.nixlore.dev>
References: <218707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218707#issuecomment-1457984054
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bisect claims [f042604](https://github.com/NixOS/nixpkgs/commit/f04260448a6a71830911c38323ee95bb803ed78e) `libgit2: 1.5.1 -> 1.6.1` broke `rav1e` build in `staging` as:

that got fixed at least on python-updates



> Broke pygit2, which does not support 1.6.x yet.

that got also fixed on python-updates
