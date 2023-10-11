From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `prefetch-npm-deps` and `npmBuildPackage` fail to resolve npm dependencies
Date: Wed, 11 Oct 2023 13:31:49 +0000
Message-ID: <260331.c1757708462@nixpkgs.nixlore.dev>
In-Reply-To: <260331@nixpkgs.nixlore.dev>
References: <260331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260331#issuecomment-1757708462
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't seem to replicate this with prefetch-npm-deps from either nixos-unstable or nixos-23.05 (or nixos-22.11, since I see that it is still in your root channel list...)

Could you tell me more about your environment? Like what kind of network you are connected to, whether there is a proxy, etc and also can you share the exact way you are running `prefetch-npm-deps` and/or getting it into your `PATH` to run?

Thanks for the report!
