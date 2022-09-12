From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Mon, 12 Sep 2022 12:33:29 +0000
Message-ID: <176557.c1243674791@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#issuecomment-1243674791
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it make sense to separate reference documentation from guides?

@olafklingt yes, and we should still merge this as is. We can always move around contents later. PRs should be as small as possible to get any changes in at all, otherwise it's too much of a burden for both authors and reviewers. Migrating a section to a different resource is conceptually a small change that is easy to make and review.
