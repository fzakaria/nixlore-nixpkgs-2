From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python310Packages.attrs: 22.1.0 -> 22.2.0
Date: Thu, 29 Dec 2022 16:48:19 +0000
Message-ID: <207458.c1367458375@nixpkgs.nixlore.dev>
In-Reply-To: <207458@nixpkgs.nixlore.dev>
References: <207458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207458#issuecomment-1367458375
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the help, guys. I have updated the PR addressing the review comments. I kept the `format` as `other` in the test derivation, since using `pyproject` didn't work (admittedly, I didn't try very hard -- only tried copying `pyproject.toml` over).
