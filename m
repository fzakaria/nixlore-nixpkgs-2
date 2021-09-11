From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create maddy nixos module
Date: Sat, 11 Sep 2021 13:15:30 +0000
Message-ID: <133256.c917406009@nixpkgs.nixlore.dev>
In-Reply-To: <133256@nixpkgs.nixlore.dev>
References: <133256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133256#issuecomment-917406009
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny - it looks like the `systemd` units aren't included in the nixpkgs package :man_shrugging:, but I created a PR to fix this in https://github.com/NixOS/nixpkgs/pull/137379. Please review, test, and approve PR. I have never used `maddy` so I wouldn't want to merge that PR without you (or someone else) testing. Thanks!
