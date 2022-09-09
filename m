From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: detect unicode properly
Date: Fri, 09 Sep 2022 12:11:07 +0000
Message-ID: <183904.c1241901193@nixpkgs.nixlore.dev>
In-Reply-To: <183904@nixpkgs.nixlore.dev>
References: <183904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183904#issuecomment-1241901193
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yu-re-ka can you please mention in the original PR when you revert it? I assumed this was still merged and was quite confused when the issue was suddenly no longer fixed. Also please do not push to master and create a PR. Since the PR got merged there can be other changes and this could have triggered an eval error even when you locally tested it.

https://github.com/NixOS/nixpkgs/commit/bb5b6029aa2303104f2f15af83068a4663a91f09

PS: Please unblock me so that I can comment that directly on the commit.
