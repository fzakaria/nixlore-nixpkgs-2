From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Status of macOS
Date: Sat, 01 May 2021 14:55:09 +0000
Message-ID: <116341.c830645107@nixpkgs.nixlore.dev>
In-Reply-To: <116341@nixpkgs.nixlore.dev>
References: <116341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116341#issuecomment-830645107
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anybody know what broke [`darwin.network_cmds`](https://github.com/NixOS/nixpkgs/blob/be598f39803a654d4c4c811bcfd531600e0ff5c0/pkgs/os-specific/darwin/apple-source-releases/network_cmds/default.nix), see Issue https://github.com/NixOS/nixpkgs/issues/118195?

This is needed for this pr https://github.com/NixOS/nixpkgs/pull/106465 and possibly related to https://github.com/NixOS/nixpkgs/issues/119866.
