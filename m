From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] contributing: lower changelog to should
Date: Mon, 25 Aug 2025 15:08:01 +0000
Message-ID: <241475.r3151917233@nixpkgs.nixlore.dev>
In-Reply-To: <241475@nixpkgs.nixlore.dev>
References: <241475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241475#pullrequestreview-3151917233
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I disagree with this change as well and would rather like to try to _enforce_ changelog links more, via CI.

I'd like to add to this. I think that we **EITHER** strictly enforce this or make it a should. It shouldn't be a hard requirement, but then not actually a requirement unless a reviewer is feeling like today it's gonna be a rule, tomorrow not.

It's like with formatting really, either it's strictly defined and tooled in CI so there isn't gonna be a possibility for bikeshedding, or it's simply not required. Exclude the middle ground, remove the grey area!

And if we want to make it a hard rule, we only do so after or while making a CI check for it :P (which is something I would be perfectly fine with)
