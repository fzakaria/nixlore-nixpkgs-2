From: "kvark" <kvark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Register moz-phab package and dependencies
Date: Fri, 19 Nov 2021 16:05:36 +0000
Message-ID: <146430.c974200696@nixpkgs.nixlore.dev>
In-Reply-To: <146430@nixpkgs.nixlore.dev>
References: <146430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146430#issuecomment-974200696
X-GitHub-Login: kvark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is not how github works. The patch will pretty much exist forever. There is no guarantee that this branch is going to be alive tomorrow.

I experienced first-hand how github can garbage collect unreferenced revisions. If it's not a part of history of any branch, it knows it can just kill the revision. If a branch is rewritten or removed, then the old commit will not be referenced any more.
