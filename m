From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-20.09] openblas: 0.3.10 -> 0.3.12
Date: Sun, 31 Jan 2021 15:36:49 +0000
Message-ID: <108709.r579906253@nixpkgs.nixlore.dev>
In-Reply-To: <108709@nixpkgs.nixlore.dev>
References: <108709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108709#pullrequestreview-579906253
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think it's find for now, I would like for it to be updated to 0.3.13 though, as 0.3.12 has a threading issue with high core count cpus https://github.com/xianyi/OpenBLAS/issues/2993#issuecomment-730374018

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
