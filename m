From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages: switch to official CRAN repository
Date: Tue, 04 Apr 2023 23:41:19 +0000
Message-ID: <224451.r1371926593@nixpkgs.nixlore.dev>
In-Reply-To: <224451@nixpkgs.nixlore.dev>
References: <224451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224451#pullrequestreview-1371926593
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Look good @jbedo. I am a fan of using CRAN directly so long as we make it easier to override. I suggested some options on how to do that. Your PR will help us avoid the direct dependency on Posit and other vendor mirrors.
