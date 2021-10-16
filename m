From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: Remove compatibility patch for Plasma
Date: Sat, 16 Oct 2021 22:24:45 +0000
Message-ID: <141881.c945015313@nixpkgs.nixlore.dev>
In-Reply-To: <141881@nixpkgs.nixlore.dev>
References: <141881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141881#issuecomment-945015313
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building `nixosTests.plasma5` on this PR, but it fails to build due to the build of `/nix/store/fqm5myr4vd38abzs5wq7p7bf2xbnh7za-python3.9-afdko-3.5.1` failing.

Did you test this on your machine somehow?
