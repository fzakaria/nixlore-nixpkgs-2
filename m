From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_testing_bcachefs: 6.1.3-unstable-2023-02-01 -> 6.3.1-unstable-2023-05-02
Date: Sat, 13 May 2023 10:59:48 +0000
Message-ID: <219446.c1546622157@nixpkgs.nixlore.dev>
In-Reply-To: <219446@nixpkgs.nixlore.dev>
References: <219446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219446#issuecomment-1546622157
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also some discussions about initrd fixes: [#231609 (comment)](https://github.com/NixOS/nixpkgs/pull/231609#issuecomment-1546545640)

Yeah, the new mount utility is what is blocking this one too. Since you're more interested in it, do you mind overtaking this PR (turning yours in the pair bump)?
