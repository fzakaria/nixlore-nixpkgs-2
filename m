From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_latest: 13 -> 14
Date: Fri, 03 Jun 2022 13:07:22 +0000
Message-ID: <165701.c1145945765@nixpkgs.nixlore.dev>
In-Reply-To: <165701@nixpkgs.nixlore.dev>
References: <165701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165701#issuecomment-1145945765
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know... perhaps packages that can't use `llvmPackages_latest` shouldn't be pinned to it anymore?  I find it weird that `_latest` doesn't point to the latest llvm*.
