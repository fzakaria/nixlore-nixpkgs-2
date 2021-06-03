From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] lasso: Fix signature verification in AuthnResponse messages
Date: Thu, 03 Jun 2021 21:03:10 +0000
Message-ID: <125560.r675721602@nixpkgs.nixlore.dev>
In-Reply-To: <125560@nixpkgs.nixlore.dev>
References: <125560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125560#pullrequestreview-675721602
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nixpkgs-review` happy for me, nixos x86_64. Should all be effectively the same as 21.05 so :+1:

Except of course we don't seem to have `mod_auth_mellon` in 20.09, which was our route to testing this better. So I guess this is the best we can do.

Reviewed-by: risicle <risicle@users.noreply.github.com>
