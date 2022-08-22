From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovmf: expose EFI prefixes and refactor qemu-vm with it
Date: Mon, 22 Aug 2022 22:07:12 +0000
Message-ID: <187887.c1223194576@nixpkgs.nixlore.dev>
In-Reply-To: <187887@nixpkgs.nixlore.dev>
References: <187887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187887#issuecomment-1223194576
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you add some tests to `passthru.tests` in the `edk2` and `ovmf` packages?

I assume we already have tests for this, but I don't know.
