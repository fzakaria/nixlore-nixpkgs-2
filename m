From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding `ModuleBuildTiny` to `perlPackages.HTTPDaemon` regressed the cross-compilation of aarch64 iso
Date: Thu, 21 Jul 2022 10:27:27 +0000
Message-ID: <182287.c1191316938@nixpkgs.nixlore.dev>
In-Reply-To: <182287@nixpkgs.nixlore.dev>
References: <182287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182287#issuecomment-1191316938
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin I'd like to figure out why /nix/store/b0kwn69sswbk3fwf0081fkvq8hq0bvp4-perl-aarch64-unknown-linux-gnu-5.34.1-env.drv depends on perlPackages.HTTPDaemon. Do you have some more info regarding this?
