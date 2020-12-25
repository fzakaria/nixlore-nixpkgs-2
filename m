From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] WIP [20.09] minecraft: 2.1.16102 -> 2.2.909
Date: Fri, 25 Dec 2020 20:52:31 +0000
Message-ID: <107591.c751289956@nixpkgs.nixlore.dev>
In-Reply-To: <107591@nixpkgs.nixlore.dev>
References: <107591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107591#issuecomment-751289956
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see why this failed.  A change in copyDesktopItems - this can't be directly cherry-picked.  Putting on hold, will revisit shortishly.
