From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 6.0.0 -> 6.1.0
Date: Sat, 28 Aug 2021 13:02:10 +0000
Message-ID: <135877.c907623504@nixpkgs.nixlore.dev>
In-Reply-To: <135877@nixpkgs.nixlore.dev>
References: <135877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135877#issuecomment-907623504
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @erdnaxe would `fetchpatch` with `revert = true;` have worked and saved us some repo/diff size?

Yes it works. I was not aware of this option, thanks!
