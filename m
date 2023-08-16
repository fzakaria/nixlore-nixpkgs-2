From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-runner: 2.307.1 -> 2.308.0
Date: Wed, 16 Aug 2023 14:40:08 +0000
Message-ID: <249103.r1580794058@nixpkgs.nixlore.dev>
In-Reply-To: <249103@nixpkgs.nixlore.dev>
References: <249103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249103#pullrequestreview-1580794058
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think `withNode16` should be set to true so that it works as-expected out of the box, but I can understand wanting to remove the insecure package warning.

Reviewed-by: newAM <newAM@users.noreply.github.com>
