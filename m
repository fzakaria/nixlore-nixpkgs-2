From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch: apply 'Fix input_type regex for macOS systems' patch
Date: Mon, 21 Jun 2021 12:44:36 +0000
Message-ID: <127516.c865002973@nixpkgs.nixlore.dev>
In-Reply-To: <127516@nixpkgs.nixlore.dev>
References: <127516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127516#issuecomment-865002973
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > We also want to probably fetch [msteen/nix-prefetch#19](https://github.com/msteen/nix-prefetch/pull/19)
> > > 
> > > 
> > > How is that patch relevant?
> > 
> > 
> > We recently removed stdenv.lib.
> 
> How is removing `stdenv.lib` from the upstream `default.nix` relevant to the downstream package?

We are not evaluating that? I thought we did that like nixpkgs-review.
