From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yutto: 2.0.0b16 -> 2.0.0b17
Date: Tue, 03 Jan 2023 12:48:42 +0000
Message-ID: <206987.r1234502000@nixpkgs.nixlore.dev>
In-Reply-To: <206987@nixpkgs.nixlore.dev>
References: <206987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206987#pullrequestreview-1234502000
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 206987` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- biliass (python310Packages.biliass)
- python39Packages.biliass
- yutto

All binaries of the three packages provide at least basic functionality, i.e., running them with `--help` printed their help message for me.

This updates not only yutto, but also biliass, but that seems fine to me as the two seem to be related.

Reviewed-by: futile <futile@users.noreply.github.com>
