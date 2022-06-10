From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] *: riscv fixes/changes
Date: Fri, 10 Jun 2022 04:34:30 +0000
Message-ID: <168826.c1151928678@nixpkgs.nixlore.dev>
In-Reply-To: <168826@nixpkgs.nixlore.dev>
References: <168826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168826#issuecomment-1151928678
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patched U-Boot is the way to go until upstream adopts https://github.com/starfive-tech/u-boot/pull/31. See also:

- https://github.com/starfive-tech/u-boot/issues/30
- https://github.com/NixOS/nixpkgs/pull/168826#discussion_r852381630
