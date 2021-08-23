From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ghc 9.2
Date: Mon, 23 Aug 2021 10:41:16 +0000
Message-ID: <124999.c903651705@nixpkgs.nixlore.dev>
In-Reply-To: <124999@nixpkgs.nixlore.dev>
References: <124999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124999#issuecomment-903651705
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like building actually building packages is a bit far away since a lot of packages straight up don't even support 9.2.1 on HEAD versions — I guess I'll try to extend the `versionedCompilerJobs` to GHC 9.2.1 in a few weeks and see how it goes.
