From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add capstone support
Date: Fri, 19 May 2023 05:28:21 +0000
Message-ID: <232503.c1554013629@nixpkgs.nixlore.dev>
In-Reply-To: <232503@nixpkgs.nixlore.dev>
References: <232503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232503#issuecomment-1554013629
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `virtualbox` builds: https://hydra.nixos.org/eval/1795211#tabs-now-fail

Also note that all "breaking changes" are disallowed currently, in preparation for 23.05 release.
