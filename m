From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft-server: 1.19.4 -> 1.20
Date: Thu, 08 Jun 2023 17:08:49 +0000
Message-ID: <236694.r1470426261@nixpkgs.nixlore.dev>
In-Reply-To: <236694@nixpkgs.nixlore.dev>
References: <236694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236694#pullrequestreview-1470426261
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

x86_64-linux
`nix-build . -A nixosTests.minecraft-server`
`/nix/store/s32d3wpgpbgpayjlsdwklfs4ywprxymr-vm-test-run-minecraft-server`

Will merge on Ofborg.

Reviewed-by: ckiee <ckiee@users.noreply.github.com>
