From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling nixos for armv6l failing to build File-ShareDir
Date: Sun, 07 Feb 2021 15:47:04 +0000
Message-ID: <112173.c774696462@nixpkgs.nixlore.dev>
In-Reply-To: <112173@nixpkgs.nixlore.dev>
References: <112173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112173#issuecomment-774696462
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the same problem reported in https://github.com/NixOS/mobile-nixos/issues/284, but a fix still hasn't been found. I'll try to bisect the commit that introduced this regression.
