From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2021.05.16 -> 2021.06.06
Date: Mon, 07 Jun 2021 05:41:27 +0000
Message-ID: <125861.c855596686@nixpkgs.nixlore.dev>
In-Reply-To: <125861@nixpkgs.nixlore.dev>
References: <125861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125861#issuecomment-855596686
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was only doing backports as the cherrypick+test+push was trivial and I'd scripted it for some packages. 

Since the workflow has changed I've stopped doing backports.

As I'm not going to be merging/reviewing backport PRs I won't be adding the label for the automated backport so as to avoid creating a PR that may end up being ignored.

I'd suggest that whoever wants it in stable should be the one who adds the label and deals with the backport PR.
