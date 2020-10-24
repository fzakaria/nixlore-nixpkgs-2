From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: add firefox-policies w/ patch
Date: Sat, 24 Oct 2020 21:06:18 +0000
Message-ID: <94898.r516307073@nixpkgs.nixlore.dev>
In-Reply-To: <94898@nixpkgs.nixlore.dev>
References: <94898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94898#pullrequestreview-516307073
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This looks actually fine. I wonder if we should probably have this in the default firefox package. I also noted some other nits.

The commit that introduces this should also carry the information that is given in the PR description so it becomes obvious from `git blame` why this change was done.
