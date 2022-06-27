From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unrar: 6.1.6 -> 6.1.7
Date: Mon, 27 Jun 2022 01:27:34 +0000
Message-ID: <179265.c1166719822@nixpkgs.nixlore.dev>
In-Reply-To: <179265@nixpkgs.nixlore.dev>
References: <179265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179265#issuecomment-1166719822
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 179265` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.unrardll
- python39Packages.unrardll

  3 packages built:

- bazarr
- rarcrack
- unrar

(but those failures already exist so can be ignored)
