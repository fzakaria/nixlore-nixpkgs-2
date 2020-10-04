From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.localzone: revert dnspython downgrade and mark as broken
Date: Sun, 04 Oct 2020 15:21:31 +0000
Message-ID: <99568.c703271013@nixpkgs.nixlore.dev>
In-Reply-To: <99568@nixpkgs.nixlore.dev>
References: <99568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99568#issuecomment-703271013
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed that because, while it prevents people from using it in `python-packages.nix`, it is there for a reason, like many other `_<version>` attributes.
