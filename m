From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Hydra updates 3
Date: Wed, 11 May 2022 09:23:51 +0000
Message-ID: <172378.c1123420394@nixpkgs.nixlore.dev>
In-Reply-To: <172378@nixpkgs.nixlore.dev>
References: <172378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172378#issuecomment-1123420394
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not so sure about the autoformatting, it makes it harder to compare with the upstream expression (which I'd consider "canonical").

If we're getting rid of multi-versioning (I'm in favour!), we should also remove the multi-versioning from the nixos test for hydra.

Other than that, LGTM :+1:
