From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnuradio3_8.pkgs.osmosdr: reduce closure size in total by ~300MB
Date: Fri, 29 Apr 2022 14:59:36 +0000
Message-ID: <170811.c1113421415@nixpkgs.nixlore.dev>
In-Reply-To: <170811@nixpkgs.nixlore.dev>
References: <170811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170811#issuecomment-1113421415
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `Error: detected mismatched Qt dependencies:`
> 
> What package is the source of this error?

nixpkgs-review trying to symlink join qtbase 5.12 and 5.15.
