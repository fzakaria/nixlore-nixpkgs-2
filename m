From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g3kb-switch: init at 1.3
Date: Wed, 12 Jul 2023 13:45:04 +0000
Message-ID: <243032.c1632559623@nixpkgs.nixlore.dev>
In-Reply-To: <243032@nixpkgs.nixlore.dev>
References: <243032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243032#issuecomment-1632559623
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, maybe this should go to top-level (all-packages.nix) rather than gnomeExtensions, since it looks like it is primarily a CLI program and the extension is just a support code?

Not sure. Although I have created a flake.nix named gnome-shell-extension-g3kb-switch for it. Is it correct?
