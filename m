From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musikcube: fix rpath for musikcube
Date: Wed, 27 Jul 2022 10:00:09 +0000
Message-ID: <182867.c1196522750@nixpkgs.nixlore.dev>
In-Reply-To: <182867@nixpkgs.nixlore.dev>
References: <182867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182867#issuecomment-1196522750
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've marked this PR ready for review @aanderse, as I believe the pragmatic path forward is to merge the changes proposed in this PR. After some input from the upstream maintainer and thinking about it a bit more the workaround here seems to solve the issue good enough for the time being.

If I find a better upstream fix for this I'll propose the changes upstream and here as necessary.
