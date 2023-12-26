From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openrazer-daemon: Move application out of python package set
Date: Tue, 26 Dec 2023 23:43:56 +0000
Message-ID: <194095.c1869825057@nixpkgs.nixlore.dev>
In-Reply-To: <194095@nixpkgs.nixlore.dev>
References: <194095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194095#issuecomment-1869825057
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is technically used as a library in openrazer-pylib

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/openrazer/pylib.nix

https://github.com/openrazer/openrazer/blob/master/pylib/setup.py#L13
