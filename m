From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] R: 4.0.4 -> 4.1.0
Date: Tue, 10 Aug 2021 15:11:00 +0000
Message-ID: <127798.c896113388@nixpkgs.nixlore.dev>
In-Reply-To: <127798@nixpkgs.nixlore.dev>
References: <127798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127798#issuecomment-896113388
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> R 4.1.1 is out! The two patches I suggested are no longer needed. To unblock this PR, I think we should disable the failing test (preferably just that single line, not the whole `stats-Ex.R` test, maybe only for aarch64) and add a comment linking to the above Bugzilla bug report. @peti, what do you think?

Yes, that sounds like a pretty good solution.
