From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Thu, 01 Dec 2022 16:41:55 +0000
Message-ID: <201859.c1334048093@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1334048093
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My point is that people won't do anything about this unless we force them to by merging this PR.

Thanks for finally making your point clear instead of being passive-aggresive. Yeah, this is a valid approach, but I still think it is not the right one, at least right now.

There are no immediate security issues after the merge of #203428, so I think we can wait a few months after pinging all maintainers and giving them a proper timeline. I am not saying for us to not merge this for 23.05, I am just asking it to not merge in the current state.

> Why haven't you done so yet? The Python maintainers have created countless PRs in the last 2 years to remove as much Python 2-related code as possible. They're sick of waiting for lazy maintainers to cut Python 2 off completely.

I did more than a bunch of PRs converting the cases that I knew there was an easy/acceptable solution. I also have a real life.

I will totally work more in this once I am pinged for all the things I maintain and there is a proper deadline, so I can plan myself for it. But clearly #148779 is not it.
