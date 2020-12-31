From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyftdi: 0.51.2 -> 0.52.0
Date: Thu, 31 Dec 2020 11:23:45 +0000
Message-ID: <107982.c752930218@nixpkgs.nixlore.dev>
In-Reply-To: <107982@nixpkgs.nixlore.dev>
References: <107982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107982#issuecomment-752930218
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107982` [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- python37Packages.alarmdecoder
- python37Packages.pyftdi
- python38Packages.alarmdecoder
- python38Packages.pyftdi
- python39Packages.alarmdecoder
- python39Packages.pyftdi

Just FYI, this is another case of a Python package that has `.py` extension in the files in the `bin`. I think eventually it would be nice to fix this (not in this PR).
