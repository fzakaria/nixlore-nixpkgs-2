From: "chasevasic" <chasevasic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install packages in user environment anymore on NixOS (22.05) `error: this derivation has bad 'meta.outputsToInstall' `
Date: Sun, 04 Sep 2022 16:17:57 +0000
Message-ID: <189555.c1236372886@nixpkgs.nixlore.dev>
In-Reply-To: <189555@nixpkgs.nixlore.dev>
References: <189555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189555#issuecomment-1236372886
X-GitHub-Login: chasevasic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tor browser has been updated, the mirrors have removed tor browser 11.5.1 but 22.05 has not updated. nixpkgs-unstable has 11.5.2 which works. tor-browser-bundle-bin 11.5.2 needs to be merged into nixos-22.05
