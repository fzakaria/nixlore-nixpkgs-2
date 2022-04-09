From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pypy3 fails to build, can't find zlib
Date: Sat, 09 Apr 2022 05:53:24 +0000
Message-ID: <167115.c1093716821@nixpkgs.nixlore.dev>
In-Reply-To: <167115@nixpkgs.nixlore.dev>
References: <167115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167115#issuecomment-1093716821
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also most likely fixed by PR #167395.  At any rate, I see it back up in (staging-next-)21.11: https://hydra.nixos.org/job/nixpkgs/staging-next-21.11/pypy3.x86_64-linux
