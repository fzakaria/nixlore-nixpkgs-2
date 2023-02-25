From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fstar: use proper z3 version and build .checked files
Date: Sat, 25 Feb 2023 21:03:28 +0000
Message-ID: <210627.c1445206019@nixpkgs.nixlore.dev>
In-Reply-To: <210627@nixpkgs.nixlore.dev>
References: <210627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210627#issuecomment-1445206019
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building `aarch64-linux` via binfmt takes too long… After 2 hours `z3` is still compiling. I will therefore just assume its as fine and merge.

At this point we have 1 formal approval, 2 WFM, and 1 succesful nixpkgs-review run.
