From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: update `emacs2nix` and elpa-devel packages
Date: Thu, 15 Jun 2023 01:03:07 +0000
Message-ID: <237756.c1592179358@nixpkgs.nixlore.dev>
In-Reply-To: <237756@nixpkgs.nixlore.dev>
References: <237756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237756#issuecomment-1592179358
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> Has this duplication occurred before? I would not have expected the change I made to `emacs2nix` ([nix-community/emacs2nix@e5389c3](https://github.com/nix-community/emacs2nix/commit/e5389c3d7be9c3af135f022d86c61767d41c364f)) to result in this kind of thing. I will see if I can fix it at the Haskell level.

Yes, this is a very old bug.

https://github.com/NixOS/nixpkgs/issues/119586

https://github.com/nix-community/emacs2nix/issues/60

https://github.com/NixOS/nixpkgs/commit/d678d2ec698e9e710c36c2b71084ad0ca6814c34#comments
