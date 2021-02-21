From: "mdevlamynck" <mdevlamynck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_14: set knownVulnerabilities
Date: Sun, 21 Feb 2021 13:27:23 +0000
Message-ID: <113054.c782858157@nixpkgs.nixlore.dev>
In-Reply-To: <113054@nixpkgs.nixlore.dev>
References: <113054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113054#issuecomment-782858157
X-GitHub-Login: mdevlamynck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Most of the packages didn't break this time.

This is good to hear! Maybe we just overreacted ^^'

> We can open an issue and ping package maintainers to fix them (triaging this would more work for the go maintainers) but what about things that aren't fixed in time?

Yes, that's a good idea. Even better if we can automate it so that go maintainers don't have to worry too much about it.

For remaining issues, there is probably no perfect solution (even if we had more resources). That being said having less of them also means less unhappy people.
