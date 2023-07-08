From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: fix build on x86_64-darwin
Date: Sat, 08 Jul 2023 06:06:21 +0000
Message-ID: <242108.c1626880402@nixpkgs.nixlore.dev>
In-Reply-To: <242108@nixpkgs.nixlore.dev>
References: <242108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242108#issuecomment-1626880402
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm that this does fix the build of `gcc` and `gfortran` on my x86_64-darwin (no emulation).
