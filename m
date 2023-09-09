From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: use custom git
Date: Sat, 09 Sep 2023 12:06:58 +0000
Message-ID: <254217.c1712496113@nixpkgs.nixlore.dev>
In-Reply-To: <254217@nixpkgs.nixlore.dev>
References: <254217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254217#issuecomment-1712496113
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

turns out, they've dropped `libgit2`, so maybe lets wait with this for a release that doesn't need it anymore?

https://gitlab.com/gitlab-org/gitaly/-/merge_requests/6317
