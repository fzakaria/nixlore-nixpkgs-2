From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ocamlPackages: update a bunch of libraries from the mirage universe
Date: Wed, 29 Sep 2021 11:50:49 +0000
Message-ID: <132550.c930103564@nixpkgs.nixlore.dev>
In-Reply-To: <132550@nixpkgs.nixlore.dev>
References: <132550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132550#issuecomment-930103564
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any value in the git history of this PR or can I squash it into a single commit (I did not test the intermediate states but I guess that there may be some broken packages in them)?

Does a merge commit make the change atomic? But yes, there is most likely intermediate breakage.
