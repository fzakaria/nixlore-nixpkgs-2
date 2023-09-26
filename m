From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] glibc: 2.37-39 -> 2.38-23
Date: Tue, 26 Sep 2023 06:03:43 +0000
Message-ID: <247401.c1734882295@nixpkgs.nixlore.dev>
In-Reply-To: <247401@nixpkgs.nixlore.dev>
References: <247401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247401#issuecomment-1734882295
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `pkgsi686Linux.libarchive` [regression](https://hydra.nixos.org/build/236165069) seems reproducible and will be relevant for wine-related packages.  (probably not a blocker to merge this PR though; I don't have time right now to look deeper)
