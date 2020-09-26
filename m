From: "ento" <ento@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerobin: update to v1.0.5
Date: Sat, 26 Sep 2020 23:18:39 +0000
Message-ID: <98734.r497034299@nixpkgs.nixlore.dev>
In-Reply-To: <98734@nixpkgs.nixlore.dev>
References: <98734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98734#pullrequestreview-497034299
X-GitHub-Login: ento
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I'm following the PR template's suggestion to review open PRs to pay back/forward the work of reviewing, and this is my first time reviewing a nixpkgs PR. I'll defer to experienced reviewers regarding best practices followed in this repo.)

Reviewed points:
* Ensure that the commit text fits the guidelines.
* Built the package locally on Debian/x86_64.
* Executable runs on Debian/x86_64. (Failed with an error; commented with a diff that made it run)
