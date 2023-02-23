From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vimPlugins.vim-trailing-whitespace:_fix_add_dyn?= =?utf-8?q?amic_TerminalOpen_for_=E2=80=A6?=
Date: Thu, 23 Feb 2023 15:21:09 +0000
Message-ID: <217838.c1441968892@nixpkgs.nixlore.dev>
In-Reply-To: <217838@nixpkgs.nixlore.dev>
References: <217838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217838#issuecomment-1441968892
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> doesn't matter that much for a vim plugin

Agreed. Just noise.

> but I see you've been doing that for other packages as well.

Yes, I don't like/agree with the boilerplate.

As a reviewer, I don't miss this information. I build/check things on my own.

> * [ ]  Tested basic functionality of all binary files (usually in `./result/bin/`)

I don't think a boolean properly reflect this. Let's say I have marked yes/no, what changes? I'd say, nothing.

Actual issue is really **time is limited** and **prioritization will happen anyway**. Ideally to what is really important.

Rant, lots of it, everywhere
---
I barely can get things up to date and handle inflow of requests (be it reviews, issues, fixes, etc). People are always complaining about everything. It's tricky to say the least. I wake up everyday to a broken system somewhere (which was the case with vim here) and then try to patch it as necessary. And try to get on. nixpkgs is not even my main thing in life and it already consumes a lot of my time.

Anyway, filling up boilerplate doesn't improve on anything and just adds up to the burden. Honestly, I'd rather do less of that.

Just the thought of you strong arming me into complying with this makes me sad. (Boilerplate => More pain)

Nixpkgs is painful. Seriously.
---

Proposed solution
I think, we should strive to do less:

Less boilerplate, less noise, less code, less packages, less words, less answers, less everything, less documentation, less issues, less PRs, less reviews, less friction, less waste, ....
If we are doing too much, it is wrong. I should talk less, answer less. Seriously. Odds of replies going awry is real. (Happened before.)

Time = Life > boilerplate

Btw, thanks for the review/merge.

And sorry for the annoyance.
