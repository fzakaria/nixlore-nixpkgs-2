From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.MathPlanePath: 127 -> 129
Date: Sun, 31 Jan 2021 01:27:18 +0000
Message-ID: <111222.r579845273@nixpkgs.nixlore.dev>
In-Reply-To: <111222@nixpkgs.nixlore.dev>
References: <111222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111222#pullrequestreview-579845273
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

`perl530Packages.MathPlanePath` fails due to an issue with `Math::BigInt::Lite` on `perl530`, will open separate PR for this.

Reviewed-by: stigtsp <stigtsp@users.noreply.github.com>
