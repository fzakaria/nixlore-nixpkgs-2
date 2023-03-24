From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snappy: 1.1.9 -> 1.1.10
Date: Fri, 24 Mar 2023 10:16:46 +0000
Message-ID: <221215.c1482564003@nixpkgs.nixlore.dev>
In-Reply-To: <221215@nixpkgs.nixlore.dev>
References: <221215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221215#issuecomment-1482564003
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, this broke x86_64-darwin build:
https://hydra.nixos.org/build/213305017

It's part of PR #221461
