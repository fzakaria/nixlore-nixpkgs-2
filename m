From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steam: fix proton versions with pressure-vessel
Date: Sun, 28 Feb 2021 19:03:18 +0000
Message-ID: <114024.c787503532@nixpkgs.nixlore.dev>
In-Reply-To: <114024@nixpkgs.nixlore.dev>
References: <114024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114024#issuecomment-787503532
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not tested with 20.09 and just overriding steam and the module. I build my config from master with nix flakes. Could you try it? Maybe back porting requires special attention.

Additionally, I have not checked if this has hit the nixpkgs-unstable channel yet, maybe it just isn't applied?

Regardless, I will take a look. I expect to be able to do so today, actually.
