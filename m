From: "habere-et-dispertire" <habere-et-dispertire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mat2: 0.12.2 -> 0.12.3
Date: Mon, 07 Mar 2022 22:40:07 +0000
Message-ID: <155170.c1061213501@nixpkgs.nixlore.dev>
In-Reply-To: <155170@nixpkgs.nixlore.dev>
References: <155170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155170#issuecomment-1061213501
X-GitHub-Login: habere-et-dispertire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mat2` fails to install on macOS with a `libcap` dependency.

the author of `mat2` does not understand this dependency:

https://0xacab.org/jvoisin/mat2/-/issues/161

Happy to investigate/help out, but new to nix. :)
