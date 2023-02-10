From: "boeyms" <boeyms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make gprbuild build on Darwin
Date: Fri, 10 Feb 2023 15:50:54 +0000
Message-ID: <211526.c1426002941@nixpkgs.nixlore.dev>
In-Reply-To: <211526@nixpkgs.nixlore.dev>
References: <211526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211526#issuecomment-1426002941
X-GitHub-Login: boeyms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What you can do is define `fixGPRBuildDarwinDylibNames` so you can have a quicker feedback loop and afterward you can rename it and PR staging (it is dedicated for mass re build) and then we can come back with this PR. You can ping at NixOS/darwin-maintainers for this.

The first part you mention is what I was intending to do, and have now done. Thanks for the confirmation regarding the second part.
