From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pytest-sugar: 0.9.3 -> 0.9.4
Date: Tue, 07 Jul 2020 20:00:46 +0000
Message-ID: <92573.c655095724@nixpkgs.nixlore.dev>
In-Reply-To: <92573@nixpkgs.nixlore.dev>
References: <92573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92573#issuecomment-655095724
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks good to me, I'd just prefer to have two commits instead of six: upgrade version and using pytestCheckHook.

I disagree for the sake of potentially needing to cherry pick to a release branch. Having 2 commits would carry over more changes than potentially necessary
