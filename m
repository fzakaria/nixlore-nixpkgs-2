From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swap: always allocate with dd
Date: Thu, 12 Nov 2020 00:05:05 +0000
Message-ID: <102068.c725733212@nixpkgs.nixlore.dev>
In-Reply-To: <102068@nixpkgs.nixlore.dev>
References: <102068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102068#issuecomment-725733212
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marking as a draft for now.
If the kernel is going to get an ext4 patch instead, then this should be closed.
It sounds like this is also a non-issue on sufficiently modern XFS as well, a detail which I didn't pick up on before.
