From: "shadowrylander" <shadowrylander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gum: init at 0.1.0
Date: Sat, 30 Jul 2022 01:58:53 +0000
Message-ID: <183396.c1200064091@nixpkgs.nixlore.dev>
In-Reply-To: <183396@nixpkgs.nixlore.dev>
References: <183396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183396#issuecomment-1200064091
X-GitHub-Login: shadowrylander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My overlays and callPackages not specific to my nixos config are here: https://github.com/sylvorg/settings/blob/main/flake.nix#L727

I just used `final.callPackage` on it; it was pretty much an exact copy of the current derivation here!
