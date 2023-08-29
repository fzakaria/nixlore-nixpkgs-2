From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobble: init at 1.3
Date: Tue, 29 Aug 2023 15:09:06 +0000
Message-ID: <251335.c1697633181@nixpkgs.nixlore.dev>
In-Reply-To: <251335@nixpkgs.nixlore.dev>
References: <251335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251335#issuecomment-1697633181
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should it be removed as well, or is this ment for ofborg devs to track down issues?

Should be fine I think.

> Speaking of that last check, its been in those state for more then 24hs which is not really supposed to take that long isn't it? Also I am not sure, why it is trying to run tests on aarch64-darwin as this package should be (at least for now) be linux only, as I have no idea if gobble would work at all on darwin in general.

I'll ask in the matrix room to get someone with the right perms to come and have it re-evaluate.
