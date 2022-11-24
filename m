From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prefetch-npm-deps: fix hash stability
Date: Thu, 24 Nov 2022 02:02:34 +0000
Message-ID: <202599.c1325852559@nixpkgs.nixlore.dev>
In-Reply-To: <202599@nixpkgs.nixlore.dev>
References: <202599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202599#issuecomment-1325852559
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I split the docs change into a separate commit, to make it clear that that was caused by the previous changes. Thoughts?

It looks like you may have ordered that commit before the fix rather than after (which doesn't particularly matter since it's a doc change), but separating it out to another commit is fine with me
