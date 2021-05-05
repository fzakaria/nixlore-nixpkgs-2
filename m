From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hnix: unbreak
Date: Wed, 05 May 2021 10:54:45 +0000
Message-ID: <121668.c832596341@nixpkgs.nixlore.dev>
In-Reply-To: <121668@nixpkgs.nixlore.dev>
References: <121668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121668#issuecomment-832596341
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mean this probably could have been done with fetchPatch, but since we will rip this out on the next hnix release, I don‘t care.

It can't unless you apply like 5 intermediate patches since the PR patch doesn't apply.
