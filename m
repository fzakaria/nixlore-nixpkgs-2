From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: remove explicit flag to include ZGC
Date: Mon, 18 Sep 2023 21:12:49 +0000
Message-ID: <252181.c1724433739@nixpkgs.nixlore.dev>
In-Reply-To: <252181@nixpkgs.nixlore.dev>
References: <252181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252181#issuecomment-1724433739
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Borderline staging candidate, usually the cutoff is at 1000 packages, this is below that but it might still be good to review [rebasing-between-branches](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging). Other than that there seems to be some additional problems, these are addressed in #255971, where you will also find your commit.
