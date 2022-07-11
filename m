From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [22.05] Unbreak conan (upgrade pyjwt, conan)
Date: Mon, 11 Jul 2022 06:09:39 +0000
Message-ID: <178579.c1180003901@nixpkgs.nixlore.dev>
In-Reply-To: <178579@nixpkgs.nixlore.dev>
References: <178579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178579#issuecomment-1180003901
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... and it also caused a [few python packages](https://hydra.nixos.org/eval/1770957?filter=python3&compare=1770478) to miss module `six`, though I have no idea why.
