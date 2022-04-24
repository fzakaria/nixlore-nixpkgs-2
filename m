From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: create new package
Date: Sun, 24 Apr 2022 12:36:24 +0000
Message-ID: <167249.c1107832625@nixpkgs.nixlore.dev>
In-Reply-To: <167249@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249#issuecomment-1107832625
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it even possible to test the Nix module without actually running the NixOS?

You could use the testing facilities that the module system provides (uses KVM) or just fire up a nixos VM on your own.
