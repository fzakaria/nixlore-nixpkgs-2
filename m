From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lua: support non-Darwin non-Linux OSes; clean up
Date: Sat, 15 May 2021 07:40:09 +0000
Message-ID: <119860.c841616656@nixpkgs.nixlore.dev>
In-Reply-To: <119860@nixpkgs.nixlore.dev>
References: <119860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119860#issuecomment-841616656
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After 539ad4f811 it looks good, but if you have a better idea...
`pkgsCross.x86_64-netbsd.lua` still seems OK to me.
