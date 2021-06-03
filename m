From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests/test-driver: add shell_interact
Date: Thu, 03 Jun 2021 12:26:52 +0000
Message-ID: <125372.c853829729@nixpkgs.nixlore.dev>
In-Reply-To: <125372@nixpkgs.nixlore.dev>
References: <125372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125372#issuecomment-853829729
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe we can plug into the tmux backend even if not using tmux?

Excellent idea! I plan to use `byobu` which has an `F1` cheatsheet and a complete `F9` (iirc) help menu.

We could easily advertise the `F1` cheat sheet as the MOTD.
