From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc{6..11}: import a patch into nixpkgs
Date: Fri, 26 May 2023 11:10:00 +0000
Message-ID: <234204.c1564229036@nixpkgs.nixlore.dev>
In-Reply-To: <234204@nixpkgs.nixlore.dev>
References: <234204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234204#issuecomment-1564229036
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was discussed [in #dev chat](https://matrix.to/#/!kjdutkOsheZdjqYmqp:nixos.org/$PZ3vTKt7lUiE4AjBWR94kGkWwTQrASAS5m0_8EYaTQE?via=nixos.org&via=matrix.org&via=nixos.dev).

On 22.11 this would be a huge rebuild, so I guess we can just leave it be.  You only encounter this error if you disable using cache.nixos.org
