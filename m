From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IPTSD commands missing, and `/dev/ipts/0` does not exist when building with surface pro kernel
Date: Fri, 30 Jun 2023 10:30:53 +0000
Message-ID: <240612.c1614461896@nixpkgs.nixlore.dev>
In-Reply-To: <240612@nixpkgs.nixlore.dev>
References: <240612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240612#issuecomment-1614461896
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest you don't use nixos-hardware. Then iptsd should work fine as long as you use the correct kernel.
