From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.pkgs.debugpy
Date: Wed, 15 Mar 2023 18:27:25 +0000
Message-ID: <221359.c1470550356@nixpkgs.nixlore.dev>
In-Reply-To: <221359@nixpkgs.nixlore.dev>
References: <221359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221359#issuecomment-1470550356
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh nice catch! I'll try a git bisect on the [staging-next PR](https://github.com/NixOS/nixpkgs/pull/219444) to try to narrow down the cause.
