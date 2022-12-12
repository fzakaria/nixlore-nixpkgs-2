From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39: 3.9.15 -> 3.9.16; python310: 3.10.8 -> 3.10.9
Date: Mon, 12 Dec 2022 10:12:13 +0000
Message-ID: <204902.c1346215579@nixpkgs.nixlore.dev>
In-Reply-To: <204902@nixpkgs.nixlore.dev>
References: <204902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204902#issuecomment-1346215579
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe just reverting https://github.com/python/cpython/commit/300d812fd1c4d9244e71de0d228cc72439d312a7 for now.
I can at least try x86_64-linux builds with that in the meantime.
