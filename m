From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] *: riscv fixes/changes
Date: Sat, 09 Jul 2022 01:30:17 +0000
Message-ID: <168826.c1179454538@nixpkgs.nixlore.dev>
In-Reply-To: <168826@nixpkgs.nixlore.dev>
References: <168826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168826#issuecomment-1179454538
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree with @samueldr that we shouldn't be adding new vendor kernels to Nixpkgs. We have [nixos-hardware](https://github.com/NixOS/nixos-hardware/) for that sort of thing. The firmware package is probably okay for Nixpkgs though, and opensbi.

OpenSBI-master is likely not needed anymore due to a new version release, I have not tested it yet though.
