From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs_14: drop
Date: Mon, 23 Oct 2023 09:54:56 +0000
Message-ID: <258427.c1774832079@nixpkgs.nixlore.dev>
In-Reply-To: <258427@nixpkgs.nixlore.dev>
References: <258427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258427#issuecomment-1774832079
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> >Can we keep nodejs_14 behind some knownVulnerable or similar? 
> 
> I think that is the current status, nodejs_14 _is_ marked as vulnerable due openssl-1.1.
> 
> I planned to drop Nodejs 14 and 16 for Release 23.11, and I believe the release managers also think so 
> cc: @RaitoBezarius @figsoda 
> https://github.com/NixOS/nixpkgs/blob/cb9e968437faec0c0b72804d32e360042e05442c/pkgs/top-level/release.nix#L32-L38

Let me know when you feel like this is ready to merge.
