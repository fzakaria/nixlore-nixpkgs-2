From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: backport OpenSSL 1.1.1t to the tree
Date: Fri, 21 Jul 2023 22:35:40 +0000
Message-ID: <244727.c1646310179@nixpkgs.nixlore.dev>
In-Reply-To: <244727@nixpkgs.nixlore.dev>
References: <244727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244727#issuecomment-1646310179
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A nixosTests.boot.uefiCdrom` passes on this branch on an x86_64 nixos unstable host
