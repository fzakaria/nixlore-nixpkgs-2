From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: 1.10.3.855 -> 1.10.3.933
Date: Fri, 06 Aug 2021 19:12:30 +0000
Message-ID: <131960.c894465202@nixpkgs.nixlore.dev>
In-Reply-To: <131960@nixpkgs.nixlore.dev>
References: <131960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131960#issuecomment-894465202
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a personal preference, I prefer to have older versions, but more tested. But you can, of course, disagree with me, and that's fine

I think that `unstable` should have the most up-to-date packages, while stable should have stable, tested versions. Maybe my early attempt to backport this change to 21.05 was a mistake, but the act of bumping itself should be fine.

And it is important to bump early so we get those bugs faster too. At least, those are my 2c.
