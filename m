From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: get rid of `with lib;` and friends
Date: Fri, 13 Jan 2023 12:51:13 +0000
Message-ID: <209325.r1247568821@nixpkgs.nixlore.dev>
In-Reply-To: <209325@nixpkgs.nixlore.dev>
References: <209325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209325#pullrequestreview-1247568821
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We can't merge this before we don't have some consensus otherwise the next person is going to revert it and then we all are not making good use of our time.

I would suggest that we split out all the uncontroversial changes into separate, treewide PRs so that they can be merged faster and the merge conflicts are reduced. 

Also please do not self merge this PR.
