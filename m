From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.cargoSetupHook: allow all lints
Date: Wed, 26 Apr 2023 13:53:46 +0000
Message-ID: <225938.c1523463642@nixpkgs.nixlore.dev>
In-Reply-To: <225938@nixpkgs.nixlore.dev>
References: <225938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225938#issuecomment-1523463642
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We've had multiple occurrences of packages that don't compile after a rustc bump due to new lints.
> 
> Could you paste some links of them?

See all the cherry-picked commits in https://github.com/NixOS/nixpkgs/pull/213287 as an example, and I know @vcunat sees this regularly.
