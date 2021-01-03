From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.mocket: 3.9.4 -> 3.9.35
Date: Sun, 03 Jan 2021 23:40:39 +0000
Message-ID: <108355.c753693489@nixpkgs.nixlore.dev>
In-Reply-To: <108355@nixpkgs.nixlore.dev>
References: <108355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108355#issuecomment-753693489
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 108355` [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python39Packages.geoip2
- python39Packages.sopel

  7 packages built:

- python37Packages.geoip2
- python37Packages.mocket
- python37Packages.sopel
- python38Packages.geoip2
- python38Packages.mocket
- python38Packages.sopel
- python39Packages.mocket

I did a double check in the repository, and seems that yes this version (3.9.35) is a greater release than 3.9.4 (even if there is no 3.9.6-3.9.34 as you would expect).

So everything seems fine, but anyway this version looks kinda crazy.
