From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asgiref: 3.2.10 -> 3.3.1
Date: Sat, 02 Jan 2021 08:22:11 +0000
Message-ID: <108201.c753446834@nixpkgs.nixlore.dev>
In-Reply-To: <108201@nixpkgs.nixlore.dev>
References: <108201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108201#issuecomment-753446834
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 108201` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python39Packages.datasette

  13 packages failed to build:

- datasette (python38Packages.datasette)
- mitmproxy (python38Packages.mitmproxy)
- python38Packages.asgiref
- python38Packages.channels
- python38Packages.channels-redis
- python38Packages.daphne
- python38Packages.django_3
- python39Packages.asgiref
- python39Packages.channels
- python39Packages.channels-redis
- python39Packages.daphne
- python39Packages.django_3
- python39Packages.mitmproxy

  7 packages built:

- python37Packages.asgiref
- python37Packages.channels
- python37Packages.channels-redis
- python37Packages.daphne
- python37Packages.datasette
- python37Packages.django_3
- python37Packages.mitmproxy

probably sandbox.
