From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dota 2 fails to launch after recent update
Date: Thu, 09 Mar 2023 09:51:37 +0000
Message-ID: <217344.c1461688827@nixpkgs.nixlore.dev>
In-Reply-To: <217344@nixpkgs.nixlore.dev>
References: <217344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217344#issuecomment-1461688827
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leiserfg:
> Moving to unstable fixed the issue indeed.

Based on that, it is quite likely that what you are seeing is a variation of https://github.com/ValveSoftware/steam-runtime/issues/562, for which see https://github.com/ValveSoftware/steam-runtime/issues/562#issuecomment-1446942585 for a solution that is available to test via the *Steam Linux Runtime - soldier* beta.
