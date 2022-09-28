From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron apps: fix wayland window decorations
Date: Wed, 28 Sep 2022 09:38:54 +0000
Message-ID: <192659.c1260650215@nixpkgs.nixlore.dev>
In-Reply-To: <192659@nixpkgs.nixlore.dev>
References: <192659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192659#issuecomment-1260650215
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think `UseOzonePlatform` is now enabled by default on recent enough electron releases.

It looks like so!

>This PR seems fine, but I think having this for all electron apps would be better - e.g. 1password and Slack would probably benefit from having this too.

I can do that, should I push those changes to this PR or in another PR?
