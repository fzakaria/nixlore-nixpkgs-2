From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] curl: fix noproxy tailmatch issue
Date: Sun, 26 Mar 2023 14:53:36 +0000
Message-ID: <222919.c1484120761@nixpkgs.nixlore.dev>
In-Reply-To: <222919@nixpkgs.nixlore.dev>
References: <222919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222919#issuecomment-1484120761
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit message also does not follow the contributing guidelines. It should start with the package attribute. Also, the PR title says this is a backport to release-22.11, but that would mean the commits come from nixpkgs master, which is not the case.
