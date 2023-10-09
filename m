From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.9.5 -> 1.9.6
Date: Mon, 09 Oct 2023 20:03:07 +0000
Message-ID: <259376.c1753667721@nixpkgs.nixlore.dev>
In-Reply-To: <259376@nixpkgs.nixlore.dev>
References: <259376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259376#issuecomment-1753667721
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> meson.build:1:0: ERROR: Unknown options: "plugin_dell"
> ```
> on aarch64-linux.  Blocking `nixos-unstable` channel.  You know, ofBorg CI did show the error before merging...
> 
> EDIT: you even check-boxed that you built on aarch64-linux?  That's really weird.

I did build on aarch64, not sure what happened.
I can check in an hour or two.
