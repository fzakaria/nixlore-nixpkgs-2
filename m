From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: notmuch broken on latest unstable
Date: Tue, 12 Jan 2021 17:39:09 +0000
Message-ID: <109092.c758822969@nixpkgs.nixlore.dev>
In-Reply-To: <109092@nixpkgs.nixlore.dev>
References: <109092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109092#issuecomment-758822969
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I'll see if I can find time to check with the old version.

Steps I did:

1. Clone nixpkgs
2. Checkout nixos-unstable
3. Change definition and build with `nix-build -A notmuch` (then you can also see the fails)
