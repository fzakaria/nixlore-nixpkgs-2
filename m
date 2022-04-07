From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flint: set enableParallelBuilding = true
Date: Thu, 07 Apr 2022 14:27:47 +0000
Message-ID: <167690.c1091810468@nixpkgs.nixlore.dev>
In-Reply-To: <167690@nixpkgs.nixlore.dev>
References: <167690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167690#issuecomment-1091810468
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Speaking of which, why doesn't Sage get built on aarch64 hydra if it builds OK on ofBorg?

it *should* be getting built by hydra https://hydra.nixos.org/job/nixpkgs/trunk/flint.aarch64-linux
