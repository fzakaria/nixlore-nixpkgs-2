From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-vdagent: 0.21.0 -> 0.22.1
Date: Fri, 25 Feb 2022 10:20:05 +0000
Message-ID: <159897.c1050723757@nixpkgs.nixlore.dev>
In-Reply-To: <159897@nixpkgs.nixlore.dev>
References: <159897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159897#issuecomment-1050723757
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Upstream has a v0.22.1](https://gitlab.freedesktop.org/spice/linux/vd_agent/-/tags/spice-vdagent-0.22.1) to fix a potential crash but sources tarball is not yet available on the website.

Also `NIX_CFLAGS_COMPILE` is no longer necessary (fixed in v0.22.x)
