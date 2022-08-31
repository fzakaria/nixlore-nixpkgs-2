From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Gnome shell extension pano
Date: Wed, 31 Aug 2022 09:56:01 +0000
Message-ID: <189091.c1232725643@nixpkgs.nixlore.dev>
In-Reply-To: <189091@nixpkgs.nixlore.dev>
References: <189091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189091#issuecomment-1232725643
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How much work would it be to get this to work as an automatically packaged extension (i.e. through our patch mechanism in [`extensionOverrides.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome/extensions/extensionOverrides.nix)? Generally this is preferable to manually packaged extensions, as it will be easier to update in the future.
