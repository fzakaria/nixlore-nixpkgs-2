From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.llfuse: fix cross
Date: Mon, 15 Nov 2021 20:23:24 +0000
Message-ID: <145655.c969288971@nixpkgs.nixlore.dev>
In-Reply-To: <145655@nixpkgs.nixlore.dev>
References: <145655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145655#issuecomment-969288971
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 145655` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- borgbackup
- borgmatic
- pika-backup
- vorta

  2 packages built:

- python38Packages.llfuse
- python39Packages.llfuse
