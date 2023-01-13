From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] just: 1.11.0 -> 1.12.0
Date: Fri, 13 Jan 2023 13:22:37 +0000
Message-ID: <210527.c1381845291@nixpkgs.nixlore.dev>
In-Reply-To: <210527@nixpkgs.nixlore.dev>
References: <210527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210527#issuecomment-1381845291
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 210527` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- dogdns
- just
- kabeljau

Run was binfmt emulation from x86_64-linux

-----

edit: Re-ran on aarch64-linux and it passed

Result of `nixpkgs-review pr 210527` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- dogdns
- just
