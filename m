From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_{15,16,git}.libcxxabi: fix build on Darwin
Date: Sat, 26 Aug 2023 05:18:40 +0000
Message-ID: <251255.c1694169386@nixpkgs.nixlore.dev>
In-Reply-To: <251255@nixpkgs.nixlore.dev>
References: <251255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251255#issuecomment-1694169386
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest you watch ofBorg.  You'd know in advance that this breaks build on `*-linux`.  On Hydra now: https://hydra.nixos.org/eval/1798783#tabs-now-fail
