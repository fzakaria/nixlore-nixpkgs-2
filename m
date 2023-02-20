From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkYarnPackage: fix uncopied resolutions field
Date: Mon, 20 Feb 2023 16:34:57 +0000
Message-ID: <214952.c1437289925@nixpkgs.nixlore.dev>
In-Reply-To: <214952@nixpkgs.nixlore.dev>
References: <214952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214952#issuecomment-1437289925
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 thanks for alerting me. This package was not added by me, nor `mkYarnPackage`, I'm merely fixing a bug there. Or am I missing something and my changes add IFD?

What's the impact for my PR?
I'm all for fixing the IFD issue, but I'd be sad if it blocked this PR, which fixes a bug that is hard to fix on your own.
