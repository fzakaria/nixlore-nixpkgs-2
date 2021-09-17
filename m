From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-irc 0.26.1 -> 0.30.0
Date: Fri, 17 Sep 2021 13:28:49 +0000
Message-ID: <137035.c921797945@nixpkgs.nixlore.dev>
In-Reply-To: <137035@nixpkgs.nixlore.dev>
References: <137035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137035#issuecomment-921797945
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've opened an [upstream issue](https://github.com/matrix-org/matrix-python-sdk/issues/323) for the test. In the meantime, downgrading to a lower version of the library should work.

Any reason we aren't just using `nio` instead? The python sdk even recommends that: https://github.com/matrix-org/matrix-python-sdk#project-status
