From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.typesystem: fix on python3.8 and python3.9
Date: Fri, 05 Feb 2021 23:58:18 +0000
Message-ID: <107659.c774351166@nixpkgs.nixlore.dev>
In-Reply-To: <107659@nixpkgs.nixlore.dev>
References: <107659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107659#issuecomment-774351166
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be good to go:

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python39Packages.orm

  5 packages built:

- python37Packages.orm
- python37Packages.typesystem
- python38Packages.orm
- python38Packages.typesystem
- python39Packages.typesystem
