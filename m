From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ircstates: 0.11.5 -> 0.11.6; python3Packages.ircrobots: 0.3.5 -> 0.3.6
Date: Wed, 02 Dec 2020 15:29:46 +0000
Message-ID: <105703.c737304175@nixpkgs.nixlore.dev>
In-Reply-To: <105703@nixpkgs.nixlore.dev>
References: <105703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105703#issuecomment-737304175
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105703` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python39Packages.ircrobots

  5 packages built:

- python37Packages.ircrobots
- python37Packages.ircstates
- python38Packages.ircrobots
- python38Packages.ircstates
- python39Packages.ircstates

Failure due to tests failing in `python39Packages.astroid`.
