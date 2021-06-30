From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.backports-entry-points-selectable: 1.0.4 -> 1.1.0
Date: Wed, 30 Jun 2021 18:42:52 +0000
Message-ID: <128762.c871642070@nixpkgs.nixlore.dev>
In-Reply-To: <128762@nixpkgs.nixlore.dev>
References: <128762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128762#issuecomment-871642070
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That works for me, too. I was meaning to wait with the update after merging the pytest-randomly update so it couldn’t break anything, but I would be even happier if I don’t need to maintain it anymore :)

> On 30. Jun 2021, at 20:05, Jonathan Ringer ***@***.***> wrote:
> 
> ﻿
> actually, this is only used in pytest-randomly and it's getting removed in #123573. could we also just remove the package as a whole in #123573?
> 
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub, or unsubscribe.
