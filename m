From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hyppo: minor clean-up
Date: Wed, 22 Dec 2021 12:11:12 +0000
Message-ID: <149693.c999530327@nixpkgs.nixlore.dev>
In-Reply-To: <149693@nixpkgs.nixlore.dev>
References: <149693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149693#issuecomment-999530327
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 149693` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.graspologic
- python39Packages.graspologic

  2 packages built:

- python38Packages.hyppo
- python39Packages.hyppo

`python3Packages.graspologic` already failed to build on master (https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python39Packages.graspologic.x86_64-linux) so looks good to me.
