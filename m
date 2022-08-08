From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prometheus-zfs-exporter
Date: Mon, 08 Aug 2022 13:57:59 +0000
Message-ID: <185575.c1208166657@nixpkgs.nixlore.dev>
In-Reply-To: <185575@nixpkgs.nixlore.dev>
References: <185575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185575#issuecomment-1208166657
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Crossed lines, sorry, it was as fast as I could do it.

There is in principle nothing wrong with having the nixos module be part of the same PR as long as the commits are separate. 

However, the more a PR covers, the more likely getting it merged will drag out. I typically split them up (package first, module later) or do the 2 PRs concurrently.
