From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rakudo >= 2021.07 does not build successfully on Darwin
Date: Sun, 31 Oct 2021 20:29:03 +0000
Message-ID: <143908.c955786478@nixpkgs.nixlore.dev>
In-Reply-To: <143908@nixpkgs.nixlore.dev>
References: <143908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143908#issuecomment-955786478
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caused by https://github.com/NixOS/nixpkgs/commit/24eceb46b78f1d1e0b8807dceb26e1589c346ecc#diff-a55412aa44c6f5f83841d7c9b0932b51134937e67385c4f333774b35e1bb6fb9R23

Please use `tree` to show the files that a working rakudo contains on darwin
