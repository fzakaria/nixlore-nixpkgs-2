From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-desktop-portal-validate-icon re-runs itself in sandbox using unwrapped binary
Date: Tue, 29 Nov 2022 19:35:20 +0000
Message-ID: <203506.c1331192839@nixpkgs.nixlore.dev>
In-Reply-To: <203506@nixpkgs.nixlore.dev>
References: <203506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203506#issuecomment-1331192839
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be hermetic, and there have been no recent changes: https://github.com/NixOS/nixpkgs/commits/5fe4c60e49e10afd624fd0b022f92da4511f671e/pkgs/development/libraries/xdg-desktop-portal/default.nix
