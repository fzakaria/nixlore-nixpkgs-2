From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] haskell: Make haskellPackages.callPackage overridable
Date: Sun, 01 Nov 2020 11:27:04 +0000
Message-ID: <90271.c720073537@nixpkgs.nixlore.dev>
In-Reply-To: <90271@nixpkgs.nixlore.dev>
References: <90271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90271#issuecomment-720073537
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aver1y I apologize for basically missing this PR and #88841.

Are you still interested in working on these two PRs?

When reviewing this sort of stuff, it is somewhat hard to know what the exact effect of using things like `self`, or changing the way extend is handled (#88841).  (Well, I guess this PR is significantly easier to eye-ball than #88841.)

Would you also be willing to come up some sort of example that only works when the changes from these two PRs are applied?
