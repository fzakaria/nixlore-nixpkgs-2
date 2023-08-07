From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-terminal-exec: Init at 75fa03c9df3c96e16223f23b09f4d47e58a51233
Date: Mon, 07 Aug 2023 13:39:21 +0000
Message-ID: <244886.rc1285882482@nixpkgs.nixlore.dev>
In-Reply-To: <244886.patch.9f37bdf2879b@nixpkgs.nixlore.dev>
References: <244886@nixpkgs.nixlore.dev> <244886.patch.9f37bdf2879b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244886#discussion_r1285882482
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/xdg-terminal-exec/default.nix b/pkgs/applications/terminal-emulators/xdg-terminal-exec/default.nix

Nitpick: not a terminal emulator, I'd put this under `pkgs/tools/misc`.
