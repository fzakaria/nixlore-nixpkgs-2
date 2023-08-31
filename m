From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: 6.4.10 -> 6.4.11 (and higher versions) breaks TPMs on some machines
Date: Thu, 31 Aug 2023 19:33:48 +0000
Message-ID: <251967.c1701672090@nixpkgs.nixlore.dev>
In-Reply-To: <251967@nixpkgs.nixlore.dev>
References: <251967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251967#issuecomment-1701672090
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the [diff between `v6.4.10` and `v6.4.11`](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/diff/?id=v6.4.11&id2=v6.4.10&dt=2) I don't see any obvious things that might be resulting in my TPM being broken. Weird.
