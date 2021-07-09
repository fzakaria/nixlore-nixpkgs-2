From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: conda-shell fails to start "no such file"
Date: Fri, 09 Jul 2021 03:17:51 +0000
Message-ID: <114183.c876882606@nixpkgs.nixlore.dev>
In-Reply-To: <114183@nixpkgs.nixlore.dev>
References: <114183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114183#issuecomment-876882606
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mausch it is a weird error. Suddenly (2 weeks ago) on my pc `conda-shell` now works. But on my laptop which has an identical nixos/home-manager configuration I get this error. I'm convinced this has something to do with chroot and conda possibly.
