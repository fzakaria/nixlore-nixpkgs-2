From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perf: Remove the quadratic behavior in haskellPackages.ghcWithPackages
Date: Thu, 06 Oct 2022 19:14:57 +0000
Message-ID: <194391.r1133519396@nixpkgs.nixlore.dev>
In-Reply-To: <194391@nixpkgs.nixlore.dev>
References: <194391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194391#pullrequestreview-1133519396
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, but please do update your commit message to conform to CONTRIBUTING.md, i.e. it should probably start with `lib.closePropagation: `

Reviewed-by: sternenseemann <sternenseemann@users.noreply.github.com>
