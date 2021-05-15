From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rename `nixos-rebuild` to `nixos`
Date: Sat, 15 May 2021 02:43:01 +0000
Message-ID: <122715.c841587637@nixpkgs.nixlore.dev>
In-Reply-To: <122715@nixpkgs.nixlore.dev>
References: <122715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122715#issuecomment-841587637
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm merely asking for a rename, in the same spirit as #100578.

If so, then i'm against this, i would rather see a completely new tool, like with the `nix` command, than just a rename of one.
It would only cause troubles with an already existing documentation, and will bring nothing new.

`nixos` should be a replacement for all? of the `nixos-*` tools, like `nix` is a replacement for `nix-*` tools with the improved UI/UX.
Just renaming `nixos-rebuild` would prevent such tool from existing at all, as it would make adoptation extremely hard.
