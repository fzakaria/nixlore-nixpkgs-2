From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs-nox: some desktop files and missing and some do not work
Date: Mon, 04 Sep 2023 18:20:31 +0000
Message-ID: <251682.c1705598670@nixpkgs.nixlore.dev>
In-Reply-To: <251682@nixpkgs.nixlore.dev>
References: <251682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251682#issuecomment-1705598670
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `mainProgram` should not be set when emacs-nox is installed.
https://github.com/NixOS/nixpkgs/blob/fcf38c9baca5f009ceb601353dcb1857c29d3e06/pkgs/applications/editors/emacs/sources.nix#L65
