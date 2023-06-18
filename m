From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckdb: 0.8.0 -> 0.8.1
Date: Sun, 18 Jun 2023 12:04:52 +0000
Message-ID: <238395.c1596121715@nixpkgs.nixlore.dev>
In-Reply-To: <238395@nixpkgs.nixlore.dev>
References: <238395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238395#issuecomment-1596121715
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this a new criteria? I don't remember this requirement from previous PRs. Happy to add it though. Is there anything needed beyond "The motivation for this change is to update the version of `$package`?"

I only consider this a clarification, of what a motivation can be, but that happend in 2022/04. https://github.com/NixOS/nixpkgs/commit/cd00cafaaddb06e4b7075e0ca1562dd8610a9e7a

> @mweinelt Are you looking for release notes, or something more specific?

Yes, I am. Release notes are more or less a good way to understand what changed between two versions, if one does not intend to trawl through the diff. So my thinking is they are crucial to evaluate a package bump, because of dependency changes that could be missed etc..
